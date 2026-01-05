import 'dart:async';

import 'package:biciscoruna/view/station_card.dart';
import 'package:flutter/material.dart';
import '../viewmodel/station_viewmodel.dart';
import 'ui_utils.dart';

class StationListView extends StatelessWidget {
    final StationViewModel vm;

    const StationListView({super.key, required this.vm});

    @override
    Widget build(BuildContext context) {
        return AnimatedBuilder(
            animation: vm,
            builder: (_, __) {
                final state = vm.state;
                if (state.isLoading) return const Scaffold(body: Center(child: CircularProgressIndicator()));

                return Scaffold(
                    appBar: AppBar(
                        backgroundColor: Theme.of(context).colorScheme.primary,
                        title: TextField(
                            decoration: const InputDecoration(
                                hintText: 'Search stations...',
                                border: InputBorder.none,
                                hintStyle: TextStyle(color: Colors.white),
                            ),
                            style: const TextStyle(color: Colors.white),
                            onChanged: (query) => vm.setSearchQueryDebounced(query),
                        ),
                        actions: [
                            IconButton(
                                icon: UiUtils.favouriteIcon(state.showOnlyFavourites),
                                onPressed: vm.toggleOnlyFavourites,
                            ),
                        ],
                    ),
                    body: ListView(
                        children: vm.filteredStations.map((station) {
                            final isFav = state.favourites.contains(station.id);
                            final expanded = state.expandedStationId == station.id;

                            return StationCard(
                                key: ValueKey(station.id),
                                station: station,
                                isExpanded: expanded,
                                isFavourite: isFav,
                                onToggleFavourite: () => vm.toggleFavourite(station.id),
                                onToggleExpanded: () => vm.toggleExpanded(station.id),
                            );
                        }).toList(),
                    ),
                );
            },
        );
    }
}
