import 'package:biciscoruna/view/ui_utils.dart';
import 'package:flutter/material.dart';
import '../models/station.dart';

class StationCard extends StatelessWidget {
    final Station station;
    final bool isExpanded;
    final bool isFavourite;
    final VoidCallback onToggleFavourite;
    final VoidCallback onToggleExpanded;

    const StationCard({
        super.key,
        required this.station,
        required this.isExpanded,
        required this.isFavourite,
        required this.onToggleFavourite,
        required this.onToggleExpanded,
    });

    Color _backgroundColor() {
        if (station.bikesAvailable == 0) return Colors.red.shade300;
        final ratio = station.bikesAvailable / station.capacity;
        if (ratio < 0.3) return Colors.orange.shade300;
        if (ratio < 0.6) return Colors.yellow.shade300;
        return Colors.green.shade300;
    }

    @override
    Widget build(BuildContext context) {
        return Card(
            color: _backgroundColor(),
            child: Column(
                children: [
                    ListTile(
                        title: Text(station.name),
                        subtitle: Text(station.address ?? ''),
                        trailing: IconButton(
                            icon: UiUtils.favouriteIcon(isFavourite, isColored: true),
                            onPressed: onToggleFavourite
                        ),
                        onTap: onToggleExpanded
                    ),
                    Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                                Text('${station.bikesAvailable}/${station.capacity} vehicles'),
                                Text('${station.docksAvailable} docks available'),
                                Text('${station.docksDisabled} disabled docks')
                            ]
                        )
                    ),
                    if (isExpanded) Padding(
                        padding: const EdgeInsets.all(8),
                        child: Column(
                            children: station.vehicleTypesAvailable
                                .map((v) => Text('${v.vehicleTypeId}: ${v.count}'))
                                .toList(),
                        ),
                    ),
                ],
            ),
        );
    }
}


