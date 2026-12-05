import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:postkeeper/data/models/collection.dart';
import 'package:postkeeper/data/models/person.dart';
import 'package:postkeeper/data/models/postcard.dart';
import 'package:postkeeper/data/models/postcard_change_event.dart';
import 'package:postkeeper/data/repositories/location_repository.dart';
import 'package:postkeeper/data/repositories/person_repository.dart';
import 'package:postkeeper/data/repositories/place_search_repository.dart';
import 'package:postkeeper/data/repositories/postcard_repository.dart';
import 'package:postkeeper/l10n/app_localizations.dart';
import 'package:postkeeper/ui/collection_view.dart';
import 'package:postkeeper/ui/contact_list_view/contact_list_view.dart';
import 'package:postkeeper/ui/contact_view/contact_view.dart';
import 'package:postkeeper/ui/keeper_view.dart';
import 'package:postkeeper/ui/location_list_view/location_list_view.dart';
import 'package:postkeeper/ui/location_picker_view/location_picker_view.dart';
import 'package:postkeeper/ui/location_picker_view/location_picker_view_model.dart';
import 'package:postkeeper/ui/main_view/main_view.dart';
import 'package:postkeeper/ui/map_view/map_view.dart';
import 'package:postkeeper/ui/postcard_edit_view/postcard_edit_view.dart';
import 'package:postkeeper/ui/postcard_view/postcard_view.dart';
import 'package:postkeeper/ui/user_view/user_view.dart';
import 'package:provider/provider.dart';

const String mainViewURI = '/main';
const String keeperViewURI = '/keeper';
const String mapViewURI = '/map';
const String userViewURI = '/user';
const String postcardViewURI = '/postcard';
const String locationListViewURI = '/locations';
const String locationPickerViewURI = '/location-picker';
const String postcardEditViewURI = '/postcard/edit';
const String collectionViewURI = '/collection';
const String contactListViewURI = '/contacts';
const String contactViewURI = '/contact';

GoRouter createAppRouter({
  required PostcardRepository postcardRepository,
  required PersonRepository personRepository,
  required PlaceSearchRepository placeSearchRepository,
  required LocationRepository locationRepository,
}) {
  final postcardChanges = ValueNotifier<PostcardChangeEvent?>(null);
  final mainViewRoute = GoRoute(
    path: mainViewURI,
    builder: (context, state) {
      return ChangeNotifierProvider(
        create: (_) =>
            MainViewModel(repository: postcardRepository, postcardChanges: postcardChanges)..initialize(),
        child: Builder(
          builder: (context) {
            return MainView(
              key: const ValueKey('main-view'),
              viewModel: context.read<MainViewModel>(),
            );
          },
        ),
      );
    },
  );

  final keeperViewRoute = GoRoute(
    path: keeperViewURI,
    builder: (context, state) {
      return ChangeNotifierProvider(
        create: (_) => KeeperViewModel(
          repository: postcardRepository,
          postcardChanges: postcardChanges,
        )..initialize(),
        child: Builder(
          builder: (context) {
            return KeeperView(
              key: const ValueKey('keeper-view'),
              viewModel: context.read<KeeperViewModel>(),
            );
          },
        ),
      );
    },
  );

  final mapViewRoute = GoRoute(
    path: mapViewURI,
    builder: (context, state) {
      return ChangeNotifierProvider(
        create: (_) => MapViewModel(
          repository: postcardRepository,
          personRepository: personRepository,
          postcardChanges: postcardChanges,
        )..initialize(),
        child: Builder(
          builder: (context) {
            return MapView(
              key: const ValueKey('map-view'),
              viewModel: context.read<MapViewModel>(),
            );
          },
        ),
      );
    },
  );

  final userViewRoute = GoRoute(
    path: userViewURI,
    builder: (context, state) {
      return ChangeNotifierProvider(
        create: (_) => UserViewModel(
          personRepository: personRepository,
          postcardRepository: postcardRepository,
        ),
        child: Builder(
          builder: (context) {
            return UserView(
              key: const ValueKey('user-view'),
              viewModel: context.read<UserViewModel>(),
            );
          },
        ),
      );
    },
  );

  final postcardViewRoute = GoRoute(
    path: postcardViewURI,
    builder: (context, state) {
      final postcard = state.extra as Postcard;

      return ChangeNotifierProvider(
        create: (_) => PostcardViewModel(
          postcard,
          repository: postcardRepository,
          onChanged: (event) => postcardChanges.value = event,
        )..initialize(),
        child: Builder(
          builder: (context) {
            return PostcardView(
              key: const ValueKey('postcard-view'),
              viewModel: context.read<PostcardViewModel>(),
            );
          },
        ),
      );
    },
  );

  final postcardEditViewRoute = GoRoute(
    path: postcardEditViewURI,
    builder: (context, state) {
      final postcard = state.extra as Postcard?;

      return ChangeNotifierProvider(
        create: (_) => PostcardEditViewModel(
          repository: postcardRepository,
          personRepository: personRepository,
          postcard: postcard,
          onChanged: (event) => postcardChanges.value = event,
        ),
        child: Builder(
          builder: (context) {
            return PostcardEditView(
              key: const ValueKey('postcard-edit-view'),
              viewModel: context.read<PostcardEditViewModel>(),
            );
          },
        ),
      );
    },
  );

  final collectionViewRoute = GoRoute(
    path: collectionViewURI,
    builder: (context, state) {
      final collection = state.extra as Collection;
      return ChangeNotifierProvider(
        create: (_) => CollectionViewModel(
          collection: collection,
          repository: postcardRepository,
          postcardChanges: postcardChanges,
        )..refresh(),
        child: Builder(builder: (context) => CollectionView(
          key: const ValueKey('collection-view'),
          viewModel: context.read<CollectionViewModel>(),
        )),
      );
    },
  );

  final contactListViewRoute = GoRoute(
    path: contactListViewURI,
    builder: (context, state) => ChangeNotifierProvider(
      create: (_) => ContactListViewModel(repository: personRepository),
      child: Builder(
        builder: (context) => ContactListView(
          key: const ValueKey('contact-list-view'),
          viewModel: context.read<ContactListViewModel>(),
        ),
      ),
    ),
  );

  final contactViewRoute = GoRoute(
    path: contactViewURI,
    builder: (context, state) => ChangeNotifierProvider(
      create: (_) => ContactViewModel(
        repository: personRepository,
        person: state.extra as Person?,
      ),
      child: Builder(
        builder: (context) => ContactView(
          key: const ValueKey('contact-view'),
          viewModel: context.read<ContactViewModel>(),
        ),
      ),
    ),
  );

  final locationPickerViewRoute = GoRoute(
    path: locationPickerViewURI,
    builder: (context, state) => ChangeNotifierProvider(
      create: (_) => LocationPickerViewModel(repository: placeSearchRepository),
      child: Builder(
        builder: (context) => LocationPickerView(
          key: const ValueKey('location-picker-view'),
          viewModel: context.read<LocationPickerViewModel>(),
        ),
      ),
    ),
  );

  final locationListViewRoute = GoRoute(
    path: locationListViewURI,
    builder: (context, state) => ChangeNotifierProvider(
      create: (_) => LocationListViewModel(repository: locationRepository),
      child: Builder(builder: (context) => LocationListView(
        key: const ValueKey('location-list-view'),
        viewModel: context.read<LocationListViewModel>(),
      )),
    ),
  );

  return GoRouter(
    initialLocation: mainViewURI,
    routes: [
      ShellRoute(
        builder: (context, state, child) => PostKeeperScaffold(child: child),
        routes: [mainViewRoute, keeperViewRoute, mapViewRoute, userViewRoute],
      ),
      postcardViewRoute,
      postcardEditViewRoute,
      collectionViewRoute,
      contactListViewRoute,
      contactViewRoute,
      locationPickerViewRoute,
      locationListViewRoute,
    ],
  );
}

class PostKeeperScaffold extends StatelessWidget {
  const PostKeeperScaffold({super.key, required this.child});

  final Widget child;

  static const _paths = [mainViewURI, keeperViewURI, mapViewURI, userViewURI];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final path = GoRouterState.of(context).uri.path;
    final index = _paths.indexOf(path);

    return Scaffold(
      body: SafeArea(child: child),
      bottomNavigationBar: NavigationBar(
        selectedIndex: index < 0 ? 0 : index,
        onDestinationSelected: (index) {
          context.go(_paths[index]);
        },
        destinations: [
          NavigationDestination(
            key: ValueKey('nav-main'),
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: l10n.navHome,
          ),
          NavigationDestination(
            key: ValueKey('nav-keeper'),
            icon: Icon(Icons.collections_bookmark_outlined),
            selectedIcon: Icon(Icons.collections_bookmark),
            label: l10n.navKeeper,
          ),
          NavigationDestination(
            key: ValueKey('nav-map'),
            icon: Icon(Icons.map_outlined),
            selectedIcon: Icon(Icons.map),
            label: l10n.navMap,
          ),
          NavigationDestination(
            key: ValueKey('nav-user'),
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: l10n.navUser,
          ),
        ],
      ),
    );
  }
}
