import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:path/path.dart' as p;
import 'package:postkeeper/data/repositories/location_repository.dart';
import 'package:postkeeper/data/repositories/mock.dart';
import 'package:postkeeper/data/repositories/person_repository.dart';
import 'package:postkeeper/data/repositories/place_search_repository.dart';
import 'package:postkeeper/data/repositories/postcard_repository.dart';
import 'package:postkeeper/data/repositories/sqlite_location_repository.dart';
import 'package:postkeeper/data/repositories/sqlite_person_repository.dart';
import 'package:postkeeper/data/repositories/sqlite_postcard_repository.dart';
import 'package:postkeeper/data/services/database/postkeeper_database.dart';
import 'package:postkeeper/data/services/google_places_service.dart';
import 'package:postkeeper/l10n/app_localizations.dart';
import 'package:postkeeper/locale_controller.dart';
import 'package:postkeeper/router.dart';
import 'package:postkeeper/ui/style.dart';
import 'package:provider/provider.dart';
import 'package:sqflite/sqflite.dart';

Future<void> main() async {
  debugPaintSizeEnabled = false;
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  const useMock = bool.fromEnvironment('USE_MOCK');
  const placeSearch = GooglePlaceSearchRepository(
    service: GooglePlacesService(),
  );
  if (useMock && kDebugMode) {
    final data = MockDataStore();
    runApp(
      PostKeeperApp(
        postcardRepository: MockPostcardRepository(store: data),
        personRepository: MockPersonRepository(store: data),
        locationRepository: MockLocationRepository(store: data),
        placeSearchRepository: placeSearch,
        onDispose: data.dispose,
      ),
    );
  } else {
    final dataDirectory = await getDatabasesPath();
    final store = await PostKeeperDatabase.open(
      path: p.join(dataDirectory, 'postkeeper.sqlite'),
    );
    runApp(
      PostKeeperApp(
        postcardRepository: SqlitePostcardRepository(
          database: store.connection,
          imageRoot: dataDirectory,
        ),
        personRepository: SqlitePersonRepository(database: store.connection),
        locationRepository: SqliteLocationRepository(
          database: store.connection,
        ),
        onDispose: () => unawaited(store.close()),
        placeSearchRepository: placeSearch,
      ),
    );
  }
}

class PostKeeperApp extends StatefulWidget {
  const PostKeeperApp({
    super.key,
    required this.postcardRepository,
    required this.personRepository,
    required this.placeSearchRepository,
    required this.locationRepository,
    this.onDispose,
  });

  final PostcardRepository postcardRepository;
  final PersonRepository personRepository;
  final PlaceSearchRepository placeSearchRepository;
  final LocationRepository locationRepository;
  final VoidCallback? onDispose;

  @override
  State<PostKeeperApp> createState() => _PostKeeperAppState();
}

class _PostKeeperAppState extends State<PostKeeperApp> {
  final _localeController = LocaleController();
  late final _router = createAppRouter(
    postcardRepository: widget.postcardRepository,
    personRepository: widget.personRepository,
    placeSearchRepository: widget.placeSearchRepository,
    locationRepository: widget.locationRepository,
  );

  @override
  void dispose() {
    _router.dispose();
    _localeController.dispose();
    widget.onDispose?.call();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: _localeController,
      child: ListenableBuilder(
        listenable: _localeController,
        builder: (context, child) => MaterialApp.router(
          title: 'PostKeeper',
          theme: buildAppTheme(),
          locale: _localeController.locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          localeResolutionCallback: (deviceLocale, supportedLocales) {
            if (deviceLocale?.languageCode == 'zh') {
              return const Locale.fromSubtags(
                languageCode: 'zh',
                scriptCode: 'Hant',
                countryCode: 'TW',
              );
            }
            return supportedLocales
                    .where(
                      (locale) =>
                          locale.languageCode == deviceLocale?.languageCode,
                    )
                    .firstOrNull ??
                const Locale('en');
          },
          routerConfig: _router,
        ),
      ),
    );
  }
}
