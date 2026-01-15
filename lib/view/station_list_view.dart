import 'package:biciscoruna/error/app_error.dart';
import 'package:flutter/material.dart';

import '../localization/lang_key.dart';
import '../localization/localization_viewmodel.dart';
import '../view/station_card.dart';
import '../viewmodel/station_viewmodel.dart';
import 'error_box.dart';
import 'language_selection.dart';
import 'ui_utils.dart';

class StationListView extends StatelessWidget {
    final StationViewModel vm;
    final LocalizationViewModel lang;

    const StationListView({
        super.key,
        required this.vm,
        required this.lang
    });

    @override
    Widget build(BuildContext context) {
        return AnimatedBuilder(
            animation: Listenable.merge([vm, lang]),
            builder: (_, __) {
                final state = vm.state;
                AppError? error = vm.errorSink.getLastError();

                if (state.isLoading) return const Scaffold(body: Center(child: CircularProgressIndicator()));

                return Scaffold(
                    appBar: AppBar(
                        backgroundColor: Theme.of(context).colorScheme.primary,
                        title: Row(
                            children: [
                                const Icon(Icons.search, color: Colors.white, size: 22),
                                const SizedBox(width: 8),
                                Expanded(
                                    child: TextField(
                                        decoration: InputDecoration(
                                            hintText: lang.t(LangKey.searchStations),
                                            border: InputBorder.none,
                                            hintStyle: const TextStyle(color: Colors.white70),
                                            isDense: true,
                                            contentPadding: EdgeInsets.zero
                                        ),
                                        style: const TextStyle(color: Colors.white),
                                        onChanged: vm.setSearchQueryDebounced
                                    )
                                )
                            ]
                        ),

                        actions: [
                            LanguageSelectorButton(lang: lang),
                            IconButton(
                                key: Key("showOnlyFavourites"),
                                icon: UiUtils.favouriteIcon(state.showOnlyFavourites),
                                onPressed: vm.toggleOnlyFavourites,
                                color: Colors.white
                            )
                        ]
                    ),
                    body: Column(
                        children: [
                            if (error != null && !error.dismissed) ErrorBox(error: error, vm: vm, lang: lang),
                            Expanded(
                                child: ListView(
                                    children: vm.filteredStations.map((station) =>
                                        StationCard(
                                            station: station,
                                            isExpanded: state.expandedStationId == station.id,
                                            isFavourite: state.favourites.contains(station.id),
                                            onToggleFavourite: () => vm.toggleFavourite(station.id),
                                            onToggleExpanded: () => vm.toggleExpanded(station.id),
                                            lang: lang
                                        )
                                    ).toList()
                                )
                            )
                        ]
                    )
                );
            }
        );
    }
}
