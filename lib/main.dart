import 'package:biciscoruna/repository/api_client.dart';
import 'package:flutter/material.dart';
import 'repository/station_repository.dart';
import 'viewmodel/station_viewmodel.dart';
import 'view/station_list_view.dart';

void main() async {
    WidgetsFlutterBinding.ensureInitialized();

    final viewModel = StationViewModel(StationRepository(ApiClient()));
    await viewModel.loadStations();
    viewModel.startAutoRefresh();

    runApp(MyApp(vm: viewModel));
}

class MyApp extends StatelessWidget {
    final StationViewModel vm;

    const MyApp({super.key, required this.vm});

    @override
    Widget build(BuildContext context) {
        return MaterialApp(
            title: 'Bike Stations',
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
                useMaterial3: true,
                colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue)
            ),
            home: StationListView(vm: vm)
        );
    }
}


