import 'error/error_notifier.dart';
import 'error/error_sink.dart';
import 'localization/lang_key.dart';
import 'localization/localization_viewmodel.dart';
import 'localization/translations.dart';
import 'repository/favourites_repository.dart';
import 'repository/https_api_client.dart';
import 'repository/lang_repository.dart';
import 'repository/station_repository.dart';
import 'viewmodel/station_viewmodel.dart';
import 'view/station_list_view.dart';
import 'package:flutter/material.dart';

void main() async {
    WidgetsFlutterBinding.ensureInitialized();

    ErrorSink errorNotifier = ErrorNotifier();

    final viewModel = await StationViewModel.init(
        StationRepository(HttpApiClient()),
        FavouritesRepository("/favourites.csv"),
        errorNotifier
    );

    final langViewModel = await LocalizationViewModel.init(
        LangRepository("/language.txt"),
        errorNotifier
    );

    Translations.validateTranslations(errorNotifier);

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
            title: lang.t(LangKey.appName),
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
                useMaterial3: true,
                colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue)
            ),
            home: StationListView(vm: vm, lang: lang)
        );
    }
}


