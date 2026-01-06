import 'package:flutter/material.dart';
import 'localization/language.dart';
import 'localization/localization_viewmodel.dart';
import 'repository/api_client.dart';
import 'repository/station_repository.dart';
import 'viewmodel/station_viewmodel.dart';
import 'view/station_list_view.dart';

void main() async {
    WidgetsFlutterBinding.ensureInitialized();

    final StationViewModel viewModel = StationViewModel(StationRepository(ApiClient()));
    await viewModel.loadStations();
    viewModel.startAutoRefresh();

    final LocalizationViewModel langViewModel = LocalizationViewModel();
    langViewModel.loadLanguage();

    runApp(MyApp(vm: viewModel, lang: langViewModel));
}

class MyApp extends StatelessWidget {
    final StationViewModel vm;
    final LocalizationViewModel lang;

    const MyApp({
        super.key,
        required this.vm,
        required this.lang
    });

    @override
    Widget build(BuildContext context) {
        return MaterialApp(
            title: 'Bike Stations',
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
                useMaterial3: true,
                colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue)
            ),
            home: StationListView(vm: vm, lang: lang)
        );
    }
}


