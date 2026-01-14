import 'package:biciscoruna/localization/lang_key.dart';
import 'package:biciscoruna/view/ui_utils.dart';
import 'package:flutter/material.dart';
import '../localization/localization_viewmodel.dart';
import '../models/station.dart';

class StationCard extends StatelessWidget {
    final Station station;
    final bool isExpanded;
    final bool isFavourite;
    final VoidCallback onToggleFavourite;
    final VoidCallback onToggleExpanded;
    final LocalizationViewModel lang;

    const StationCard({
        super.key,
        required this.station,
        required this.isExpanded,
        required this.isFavourite,
        required this.onToggleFavourite,
        required this.onToggleExpanded,
        required this.lang
    });

    Color _backgroundColor() {
        if (station.bikesAvailable == 0) return Colors.red.shade100;
        final double ratio = station.bikesAvailable / station.capacity;
        if (ratio < 0.3) return Colors.orange.shade100;
        if (ratio < 0.6) return Colors.yellow.shade100;
        return Colors.green.shade100;
    }

    @override
    Widget build(BuildContext context) {
        return Card(
            color: _backgroundColor(),
            child: InkWell(
                onTap: onToggleExpanded,
                splashColor: Colors.transparent,
                highlightColor: Colors.transparent,
                hoverColor: Colors.transparent,
                child: Column(
                    children: [
                        ListTile(
                            title: Text(station.name),
                            subtitle: Text(station.address ?? ''),
                            trailing: IconButton(
                                key: Key("fav-${station.id}"),
                                icon: UiUtils.favouriteIcon(isFavourite, isColored: true),
                                onPressed: onToggleFavourite
                            )
                        ),

                        Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 8),
                            child: Wrap(
                                spacing: 12,
                                runSpacing: 6,
                                children: [
                                    Text(
                                        '${station.bikesAvailable}/${station.capacity} ${lang.t(LangKey.vehicles)}',
                                        softWrap: false,
                                        overflow: TextOverflow.visible
                                    ),
                                    Text(
                                        '${station.docksAvailable} ${lang.t(LangKey.docksAvailable)}',
                                        softWrap: false,
                                        overflow: TextOverflow.visible
                                    ),
                                    Text(
                                        '${station.docksDisabled} ${lang.t(LangKey.docksDisabled)}',
                                        softWrap: false,
                                        overflow: TextOverflow.visible
                                    )
                                ]
                            )
                        ),

                        if (isExpanded)
                        Padding(
                            padding: const EdgeInsets.all(8),
                            child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                    ...station.vehicleTypesAvailable
                                        .map((v) => Text('${v.vehicleTypeId}: ${v.count}')),

                                    const SizedBox(height: 8),

                                    Text(
                                        '${lang.t(LangKey.lastUpdated)}: ${station.status.timeUpdated}',
                                        style: Theme.of(context).textTheme.bodySmall,
                                    ),
                                ],
                            ),
                        )
                    ],
                )
            )
        );
    }
}
