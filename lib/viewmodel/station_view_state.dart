import '../models/station.dart';

class StationViewState {
    final List<Station> stations;
    final Set<String> favourites;
    final String searchQuery;
    final bool showOnlyFavourites;
    final String expandedStationId;
    final bool isLoading;

    const StationViewState({
        required this.stations,
        required this.favourites,
        required this.searchQuery,
        required this.showOnlyFavourites,
        required this.expandedStationId,
        required this.isLoading
    });

    factory StationViewState.initial() => const StationViewState(
        stations: [],
        favourites: {},
        searchQuery: "",
        showOnlyFavourites: false,
        expandedStationId: "",
        isLoading: true
    );

    StationViewState copyWith({
        List<Station>? stations,
        Set<String>? favourites,
        String? searchQuery,
        bool? showOnlyFavourites,
        String? expandedStationId,
        bool? isLoading
    }) => StationViewState(
        stations: stations ?? this.stations,
        favourites: favourites ?? this.favourites,
        searchQuery: searchQuery ?? this.searchQuery,
        showOnlyFavourites: showOnlyFavourites ?? this.showOnlyFavourites,
        expandedStationId: expandedStationId ?? this.expandedStationId,
        isLoading: isLoading ?? this.isLoading
    );

}
