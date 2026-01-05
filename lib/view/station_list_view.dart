import 'dart:async';

import 'package:flutter/material.dart';
import '../viewmodel/station_viewmodel.dart';

class StationListView extends StatelessWidget {
    final StationViewModel vm;

    const StationListView({super.key, required this.vm});

    static IconData _favouriteIcon(bool selected) => selected ? Icons.star : Icons.star_border;
    static Color? _favouriteIconColor(bool selected) => selected ? Colors.amber : null;

    @override
    Widget build(BuildContext context) {
        Timer? debounce;

        return AnimatedBuilder(
            animation: vm,
            builder: (_, __) {
                final state = vm.state;
                if (state.isLoading) return const Scaffold(body: Center(child: CircularProgressIndicator()));
                return Scaffold(
                    appBar: AppBar(
                        title: TextField(
                            decoration: const InputDecoration(hintText: 'Search stations...', border: InputBorder.none),
                            onChanged: (query) {
                                debounce?.cancel();
                                debounce = Timer(const Duration(milliseconds: 350), () => vm.setSearchQuery(query));
                            }
                        ),
                        actions: [
                            IconButton(
                                icon: Icon(_favouriteIcon(state.showOnlyFavourites)),
                                onPressed: vm.toggleOnlyFavourites
                            )
                        ]
                    ),
                    body: ListView(
                        children: vm.filteredStations.map((s) {
                            final isFav = state.favourites.contains(s.id);
                            final expanded = state.expandedStationId == s.id;

                            return Card(
                                child: Column(
                                    children: [
                                        ListTile(
                                            title: Text(s.name),
                                            subtitle: Text(s.address ?? ''),
                                            trailing: IconButton(
                                                icon: Icon(_favouriteIcon(isFav), color: _favouriteIconColor(isFav)),
                                                onPressed: () => vm.toggleFavourite(s.id)
                                            ),
                                            onTap: () => vm.toggleExpanded(s.id)
                                        ),
                                        Padding(
                                            padding: const EdgeInsets.symmetric(horizontal: 16),
                                            child: Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                    Text('${s.bikesAvailable}/${s.capacity} vehicles'),
                                                    Text('${s.docksAvailable} docks'),
                                                ],
                                            ),
                                        ),
                                        if (expanded)
                                        Padding(
                                            padding: const EdgeInsets.all(8),
                                            child: Column(
                                                children: s.vehicleTypesAvailable
                                                    .map((v) => Text('${v.vehicleTypeId}: ${v.count}'))
                                                    .toList()
                                            ),
                                        ),
                                    ],
                                ),
                            );
                        }).toList(),
                    ),
                );
            },
        );
    }
}
