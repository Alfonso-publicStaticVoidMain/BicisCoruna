import 'dart:async';
import 'dart:io';
import 'package:biciscoruna/models/station_status.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';

import 'station_view_state.dart';
import '../models/station.dart';
import '../repository/station_repository.dart';

class StationViewModel extends ChangeNotifier {
    final StationRepository repository;

    StationViewState _state = StationViewState.initial();
    StationViewState get state => _state;

    Timer? _pollingTimer;
    Timer? _debounceTimer;

    /// Private canonical constructor.
    StationViewModel._(this.repository);

    /// Creates a new [StationViewModel] and initializes it, loading the [Station]s from the given [repository] and
    /// starting the auto-refresh of their state.
    static Future<StationViewModel> init(StationRepository repository) async {
        final svm = StationViewModel._(repository);
        await svm._loadStations();
        svm._startAutoRefresh();
        return svm;
    }

    /// Loads the stations from the repository and the favourites from the local file and updates the state with them.
    Future<void> _loadStations() async {
        try {
            final stations = await _getStations();
            final favourites = await _loadFavourites();

            _state = _state.copyWith(
                stations: stations,
                favourites: favourites,
                isLoading: false,
            );
            notifyListeners();
        }
        catch (e) {
            _state = _state.copyWith(
                isLoading: false,
                error: e.toString(),
            );
            notifyListeners();
        }
    }

    /// Constructs the list of [Station]s from the repository, by fetching their [StationInfo] and [StationStatus] and
    /// combining them into each [Station] object.
    Future<List<Station>> _getStations() async {
        final infoList = await repository.fetchStationInfo();
        final statusList = await repository.fetchStationStatus();
        final statusById = {for (final s in statusList) s.stationId : s};

        return infoList
            .where((info) => statusById.containsKey(info.stationId))
            .map((info) => Station(info: info, status: statusById[info.stationId]!))
            .toList();
    }

    /// Gets the expected location of the favourites file.
    Future<File> _favouritesFile() async {
        final Directory dir = await getApplicationDocumentsDirectory();
        return File('${dir.path}/favourites.csv');
    }

    /// Parses the content of the favourites file into a set containing the ids of the favourite [Station]s.
    Set<String> _parseCsvFileContents(String fileContents) {
        if (fileContents.trim().isEmpty) return {};
        return fileContents
            .split(',')
            .map((e) => e.trim())
            .where((e) => e.isNotEmpty)
            .toSet();
    }

    /// Gets the parsed contents of the favourites file, if present. Otherwise, initializes a new empty file and
    /// returns an empty set.
    Future<Set<String>> _loadFavourites() async {
        final File file = await _favouritesFile();
        if (!await file.exists()) {
            await file.create(recursive: true);
            await file.writeAsString("");
            return <String>{};
        }
        final String contents = await file.readAsString();
        return _parseCsvFileContents(contents);
    }

    /// Saves the given set of strings to the local file storing the favourite ids.
    Future<void> _saveFavourites(Set<String> favSet) async {
        final File file = await _favouritesFile();
        await file.writeAsString(favSet.join(','), flush: true);
    }

    /// Adds the given station id to the favourites set, and saves it to the local file and the class's [_state].
    Future<void> toggleFavourite(String stationId) async {
        final Set<String> newFavourites = Set<String>.from(_state.favourites);

        if (newFavourites.contains(stationId)) { newFavourites.remove(stationId); }
        else { newFavourites.add(stationId); }

        try { await _saveFavourites(newFavourites); }
        catch (e) {
            _state = _state.copyWith(error: 'Failed to save favourites: ${e.toString()}');
            return;
        }

        _state = _state.copyWith(favourites: newFavourites);
        notifyListeners();
    }

    /// Sets the [_state] to contain the given search query.
    void _setSearchQuery(String query) {
        _state = _state.copyWith(searchQuery: query);
        notifyListeners();
    }

    /// Sets a timer to wait a given [duration] (default of 350 ms) and then call the [_setSearchQuery] on the given
    /// query. Cancels a previous timer if active.
    void setSearchQueryDebounced(String query, {Duration duration = const Duration(milliseconds: 350)}) {
        _debounceTimer?.cancel();
        _debounceTimer = Timer(duration, () => _setSearchQuery(query));
    }

    /// Toggles the "show only favourite stations" mode on and off. Also sets the [expandedStationId] to "".
    void toggleOnlyFavourites() {
        _state = _state.copyWith(showOnlyFavourites: !_state.showOnlyFavourites, expandedStationId: "");
        notifyListeners();
    }

    /// Changes the [expandedStationId] to the given [stationId], or to null if it already was that id.
    void toggleExpanded(String stationId) {
        _state = _state.copyWith(expandedStationId: _state.expandedStationId == stationId ? "" : stationId);
        notifyListeners();
    }

    /// Gets the [Station]s filtered by the query and favourites (if applicable).
    ///
    /// If [_state.showOnlyFavourites] is true, it'll filter out the [Station]s whose [Station.id] are not present in
    /// the [_state.favourites] set.
    ///
    /// If [_state.searchQuery] is not empty, it'll filter out the [Station]s whose [Station.name] in lower case doesn't
    /// contain the query in lower case.
    List<Station> get filteredStations {
        final String query = _state.searchQuery.toLowerCase();
        final bool areWeShowingFavs = _state.showOnlyFavourites;
        final bool doWeHaveQuery = _state.searchQuery.isNotEmpty;
        final Set<String> favourites = _state.favourites;

        return _state.stations.where((station) =>
            (!areWeShowingFavs || favourites.contains(station.id)) &&
                (!doWeHaveQuery || station.name.toLowerCase().contains(query))
        ).toList();
    }

    /// Starts the timer to refresh the status of the [Station]s every interval duration (default 15 seconds).
    void _startAutoRefresh({Duration interval = const Duration(seconds: 15)}) {
        _pollingTimer?.cancel();
        _pollingTimer = Timer.periodic(interval, (_) async {
                try { await _refreshStatuses();
                }
                catch (_) { }
            }
        );
    }

    /// Updates the status of the [Station]s into new objects and updates the [_status] with them.
    Future<void> _refreshStatuses() async {
        if (_state.stations.isEmpty) return;

        final Map<String, StationStatus> statusById = {
            for (final status in await repository.fetchStationStatus()) status.stationId : status
        };

        _state = _state.copyWith(stations: _state.stations
            .map((station) => statusById[station.id] != null ? station.withStatus(statusById[station.id]!) : station)
            .toList()
        );
        notifyListeners();
    }

    /// Sets the error of the [_state] to null.
    void resetError() => _state = _state.copyWith(error: null);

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

}
