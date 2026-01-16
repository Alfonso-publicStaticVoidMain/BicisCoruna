import 'dart:async';
import 'package:biciscoruna/error/error_sink.dart';
import 'package:biciscoruna/models/station_status.dart';
import 'package:biciscoruna/repository/favourites_repository.dart';
import 'package:flutter/material.dart';

import '../error/app_error.dart';
import 'station_view_state.dart';
import '../models/station.dart';
import '../repository/station_repository.dart';

class StationViewModel extends ChangeNotifier {
    StationViewState _state = StationViewState.initial();
    StationViewState get state => _state;

    final StationRepository repository;
    final FavouritesRepository favsRepository;
    final ErrorSink errorSink;

    Timer? _pollingTimer;
    Timer? _debounceTimer;

    StationViewModel._(this.repository, this.favsRepository, this.errorSink) {
        errorSink.addListener(notifyListeners);
    }

    @visibleForTesting
    StationViewModel(this.repository, this.favsRepository, this.errorSink, this._state) {
        errorSink.addListener(notifyListeners);
    }

    /// Creates a new [StationViewModel] and initializes it, loading the [Station]s from the given [repository], the
    /// favourites from the [favsRepository] and starting the auto-refresh of their state every 15 seconds.
    static Future<StationViewModel> init(
        StationRepository repository,
        FavouritesRepository favsRepository,
        ErrorSink errorSink
    ) async {
        final svm = StationViewModel._(repository, favsRepository, errorSink);
        await svm._loadStations();
        await svm._loadFavourites();
        svm._startAutoRefresh();
        return svm;
    }

    /// Updates the state with the new parameters, if present, and also calls [notifyListeners].
    void _updateState({
        List<Station>? stations,
        Set<String>? favourites,
        String? searchQuery,
        bool? showOnlyFavourites,
        String? expandedStationId,
        bool? isLoading
    }) {
        _state = _state.copyWith(
            stations: stations,
            favourites: favourites,
            searchQuery: searchQuery,
            showOnlyFavourites: showOnlyFavourites,
            expandedStationId: expandedStationId,
            isLoading: isLoading
        );
        notifyListeners();
    }

    /// Loads the [Station]s from the [repository] and updates the state with them.
    Future<void> _loadStations() async {
        try {
            _updateState(isLoading: true);
            final stations = await repository.getStations();
            _updateState(stations: stations, isLoading: false);
        } catch (obj, stackTrace) {
            errorSink.reportError(
                message: "Error loading stations: ${obj.toString()}",
                cause: obj,
                stackTrace: stackTrace
            );
            _updateState(isLoading: false);
        }
    }

    /// Same as [_loadStations], but visible for testing.
    @visibleForTesting
    Future<void> loadStations() async => _loadStations();

    /// Loads the favourite ids from the [favsRepository] and updates the state with them.
    Future<void> _loadFavourites() async {
        try {
            _updateState(isLoading: true);
            final favourites = await favsRepository.getFavourites();
            _updateState(favourites: favourites, isLoading: false);
        } catch (obj, stackTrace) {
            errorSink.reportError(
                message: "Error loading favourites: ${obj.toString()}",
                cause: obj,
                stackTrace: stackTrace
            );
            _updateState(isLoading: false);
        }
    }

    /// Same as [_loadFavourites], but visible for testing.
    @visibleForTesting
    Future<void> loadFavourites() async => _loadFavourites();

    /// Adds the given station id to the favourites set, and saves it to the local file and the class's [_state].
    Future<void> toggleFavourite(String stationId) async {
        final Set<String> newFavourites = Set<String>.from(_state.favourites);

        newFavourites.contains(stationId)
            ? newFavourites.remove(stationId)
            : newFavourites.add(stationId);

        try {
            await favsRepository.saveFavourites(newFavourites);
            _updateState(favourites: newFavourites);
        } catch (obj, stackTrace) {
            errorSink.reportError(
                message: "Error saving favourites: ${obj.toString()}",
                cause: obj,
                stackTrace: stackTrace
            );
            _updateState(isLoading: false);
        }
    }

    /// Sets the [_state] to contain the given search query.
    void _setSearchQuery(String query) => _updateState(searchQuery: query, expandedStationId: "");

    /// Same as [_setSearchQuery], but accessible for testing.
    @visibleForTesting
    void setSearchQueryOnlyForTesting(String query) => _setSearchQuery(query);

    /// Sets a timer to wait a given [duration] (default of 350 ms) and then call the [_setSearchQuery] on the given
    /// query. Cancels a previous timer if active.
    void setSearchQueryDebounced(String query, {Duration duration = const Duration(milliseconds: 350)}) {
        _debounceTimer?.cancel();
        _debounceTimer = Timer(duration, () => _setSearchQuery(query));
    }

    /// Toggles the "show only favourite stations" mode on and off. Also sets the [expandedStationId] to "".
    void toggleOnlyFavourites() => _updateState(showOnlyFavourites: !_state.showOnlyFavourites, expandedStationId: "");

    /// Changes the [expandedStationId] to the given [stationId], or to null if it already was that id.
    void toggleExpanded(String stationId) =>
        _updateState(expandedStationId: _state.expandedStationId == stationId ? "" : stationId);


    /// Gets the [Station]s filtered by the query and favourites (if applicable).
    ///
    /// If [_state.showOnlyFavourites] is true, it'll filter out the [Station]s whose [Station.id] are not present in
    /// the [_state.favourites] set.
    ///
    /// If [_state.searchQuery] is not empty, it'll filter out the [Station]s whose [Station.name] in lower case doesn't
    /// contain the query in lower case.
    List<Station> get filteredStations {
        final String query = _state.searchQuery.toLowerCase();
        final bool showOnlyFavourites = _state.showOnlyFavourites;
        final bool emptyQuery = _state.searchQuery.isEmpty;
        final Set<String> favourites = _state.favourites;

        return _state.stations.where((station) =>
            (!showOnlyFavourites || favourites.contains(station.id))
            && (emptyQuery || station.name.toLowerCase().contains(query))
        ).toList();
    }

    /// Starts the timer to refresh the status of the [Station]s every interval duration (default 15 seconds).
    void _startAutoRefresh({Duration interval = const Duration(seconds: 15)}) {
        _pollingTimer?.cancel();
        _pollingTimer = Timer.periodic(interval, (_) async => await _refreshStatuses());
    }

    /// Updates the status of the [Station]s into new objects and updates the [_status] with them.
    Future<void> _refreshStatuses() async {
        if (_state.stations.isEmpty) return;

        try {
            final Map<String, StationStatus> statusById = {
                for (final status in await repository.fetchStationStatus()) status.stationId : status
            };

            _updateState(
                stations: _state.stations
                    .map((s) => statusById[s.id] != null ? s.withStatus(statusById[s.id]!) : s)
                    .toList(),
                isLoading: false
            );
        } catch (obj, stackTrace) {
            errorSink.reportError(
                message: "Error refreshing station status: ${obj.toString()}",
                cause: obj,
                stackTrace: stackTrace
            );
        }
    }

    /// Cancels and sets to null the [_pollingTimer] and [_debounceTimer] attributes as well as calling the parent
    /// [dispose] method.
    @override
    void dispose() {
        _pollingTimer?.cancel();
        _pollingTimer = null;
        _debounceTimer?.cancel();
        _debounceTimer = null;
        super.dispose();
    }

    void dismissError(AppError error) => errorSink.dismiss(error);

}
