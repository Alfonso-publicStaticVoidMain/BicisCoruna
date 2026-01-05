import '../models/station.dart';

class StationViewState {
    final List<Station> stations;
    final Set<String> favourites;
    final String searchQuery;
    final bool showOnlyFavourites;
    final String? expandedStationId;
    final bool isLoading;
    final String? error;

    const StationViewState({
        required this.stations,
        required this.favourites,
        required this.searchQuery,
        required this.showOnlyFavourites,
        required this.expandedStationId,
        required this.isLoading,
        required this.error,
    });

    factory StationViewState.initial() => const StationViewState(
        stations: [],
        favourites: {},
        searchQuery: '',
        showOnlyFavourites: false,
        expandedStationId: null,
        isLoading: true,
        error: null,
    );

    StationViewState copyWith({
        List<Station>? stations,
        Set<String>? favourites,
        String? searchQuery,
        bool? showOnlyFavourites,
        String? expandedStationId,
        bool? isLoading,
        String? error,
    }) {
        return StationViewState(
            stations: stations ?? this.stations,
            favourites: favourites ?? this.favourites,
            searchQuery: searchQuery ?? this.searchQuery,
            showOnlyFavourites:
            showOnlyFavourites ?? this.showOnlyFavourites,
            expandedStationId:
            expandedStationId ?? this.expandedStationId,
            isLoading: isLoading ?? this.isLoading,
            error: error,
        );
    }
}
