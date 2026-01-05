import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';

import 'station_view_state.dart';
import '../models/station.dart';
import '../repository/station_repository.dart';

class StationViewModel extends ChangeNotifier {
    final StationRepository repository;

    StationViewState _state = StationViewState.initial();
    StationViewState get state => _state;

    Timer? _pollingTimer;
    Timer? _debounce;

    StationViewModel(this.repository);

    Future<void> loadStations() async {
        try {
            final stations = await getStations();
            final favourites = await _loadFavourites();

            _state = _state.copyWith(
                stations: stations,
                favourites: favourites,
                isLoading: false,
            );
            notifyListeners();
        } catch (e) {
            _state = _state.copyWith(
                isLoading: false,
                error: e.toString(),
            );
            notifyListeners();
        }
    }

    Future<List<Station>> getStations() async {
        final infoList = await repository.fetchStationInfo();
        final statusList = await repository.fetchStationStatus();
        final statusById = {for (final s in statusList) s.stationId : s};

        return infoList
            .where((info) => statusById.containsKey(info.stationId))
            .map((info) => Station(info: info, status: statusById[info.stationId]!))
            .toList();
    }

    // Favourites
    Future<File> _favouritesFile() async {
        final dir = await getApplicationDocumentsDirectory();
        return File('${dir.path}/favourites.csv');
    }

    Set<String> _parseCsvFileContents(String fileContents) {
        if (fileContents.trim().isEmpty) return {};
        return fileContents
            .split(',')
            .map((e) => e.trim())
            .where((e) => e.isNotEmpty)
            .toSet();
    }

    Future<Set<String>> _loadFavourites() async {
        final File file = await _favouritesFile();
        if (!await file.exists()) {
            // Fallback: read asset CSV (empty at first)
            final String initialCsv = await rootBundle.loadString('assets/persistence/favourites.csv');
            await file.create(recursive: true);
            await file.writeAsString(initialCsv);
            return _parseCsvFileContents(initialCsv);
        }
        final String contents = await file.readAsString();
        return _parseCsvFileContents(contents);
    }

    Future<void> _saveFavourites(Set<String> favSet) async {
        final File file = await _favouritesFile();
        await file.writeAsString(favSet.join(','), flush: true);
    }

    Future<void> toggleFavourite(String stationId) async {
        final Set<String> currentFavourites = await _loadFavourites();
        final Set<String> newFavourites = Set<String>.from(currentFavourites);

        if (newFavourites.contains(stationId)) { newFavourites.remove(stationId); }
        else { newFavourites.add(stationId); }

        await _saveFavourites(newFavourites);

        _state = _state.copyWith(favourites: newFavourites);
        notifyListeners();
    }

    // UI state
    void setSearchQuery(String query) {
        _state = _state.copyWith(searchQuery: query);
        notifyListeners();
    }

    void setSearchQueryDebounced(String query, {Duration duration = const Duration(milliseconds: 350)}) {
        _debounce?.cancel();
        _debounce = Timer(duration, () => setSearchQuery(query));
    }

    void toggleOnlyFavourites() {
        _state = _state.copyWith(showOnlyFavourites: !_state.showOnlyFavourites, expandedStationId: null);
        notifyListeners();
    }

    void toggleExpanded(String stationId) {
        _state = _state.copyWith(expandedStationId: _state.expandedStationId == stationId ? null : stationId);
        notifyListeners();
    }

    List<Station> get filteredStations {
        return _state.stations.where((s) {
            if (_state.showOnlyFavourites && !_state.favourites.contains(s.id)) { return false; }
            if (_state.searchQuery.isNotEmpty &&
                !s.name.toLowerCase().contains(_state.searchQuery.toLowerCase())) { return false; }

            return true;
        }).toList();
    }

    // Auto-refresh
    void startAutoRefresh({Duration interval = const Duration(seconds: 15)}) {
        _pollingTimer?.cancel();
        _pollingTimer = Timer.periodic(interval, (_) async {
            try { await _refreshStatuses(); }
            catch (_) { }
        });
    }

    void _stopAutoRefresh() {
        _pollingTimer?.cancel();
        _pollingTimer = null;
    }

    Future<void> _refreshStatuses() async {
        if (_state.stations.isEmpty) return;

        final statusList = await repository.fetchStationStatus();
        final statusById = {for (final s in statusList) s.stationId : s};

        final updatedStations = _state.stations
            .map((station) {
                final newStatus = statusById[station.id];
                if (newStatus != null) { return station.withStatus(newStatus); }
                return station;
            })
            .toList();

        _state = _state.copyWith(stations: updatedStations);
        notifyListeners();
    }

    @override
    void dispose() {
        _stopAutoRefresh();
        _debounce?.cancel();
        super.dispose();
    }

}
