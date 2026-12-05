import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:postkeeper/data/models/collection.dart';
import 'package:postkeeper/data/models/postcard_change_event.dart';
import 'package:postkeeper/data/repositories/postcard_repository.dart';
import 'package:postkeeper/l10n/app_localizations.dart';
import 'package:postkeeper/router.dart';
import 'package:postkeeper/ui/core/collection_list_item.dart';
import 'package:postkeeper/ui/core/empty_postcard_state.dart';
import 'package:postkeeper/ui/core/layout.dart';
import 'package:postkeeper/ui/core/primary_view_layout.dart';
import 'package:postkeeper/ui/core/utils.dart';
import 'package:postkeeper/ui/style.dart';

class KeeperViewModel extends ChangeNotifier {
  KeeperViewModel({required this.repository, this.postcardChanges}) {
    postcardChanges?.addListener(_onPostcardChanged);
  }

  final PostcardRepository repository;
  int selectedTab = 0;
  bool loading = true;
  List<Collection> regions = [];
  List<Collection> years = [];
  List<Collection> collections = [];
  final ValueListenable<PostcardChangeEvent?>? postcardChanges;
  bool _disposed = false;
  int _collectionsRequest = 0;
  int _regionsRequest = 0;
  int _yearsRequest = 0;
  bool _refreshAllInFlight = false;

  Future<void> initialize() async {
    await Future.wait([_refreshRegions(), _refreshYears(), refreshCollections()]);
    if (_disposed) return;
    loading = false;
    notifyListeners();
  }

  void _onPostcardChanged() {
    final event = postcardChanges?.value;
    if (event == null) return;
    if (event.containsAny({PostcardChange.created, PostcardChange.location})) _refreshRegions();
    if (event.containsAny({PostcardChange.created, PostcardChange.date})) _refreshYears();
    if (event.containsAny({PostcardChange.created, PostcardChange.person})) {
      refreshCollections();
    } else if (event.changes.contains(PostcardChange.favorite)) {
      _refreshFavorites();
    }
  }

  Future<void> _refreshRegions() async {
    final request = ++_regionsRequest;
    final result = await repository.getCollectionsByRegion();
    if (_disposed || request != _regionsRequest) return;
    regions = result;
    notifyListeners();
  }

  Future<void> _refreshYears() async {
    final request = ++_yearsRequest;
    final result = await repository.getCollectionsByYear();
    if (_disposed || request != _yearsRequest) return;
    years = result;
    notifyListeners();
  }

  Future<void> _refreshFavorites() async {
    if (loading || collections.isEmpty || _refreshAllInFlight) {
      await refreshCollections();
      return;
    }
    final request = ++_collectionsRequest;
    final favorites = await repository.getAllFavorite();
    if (_disposed || request != _collectionsRequest) return;
    collections = [favorites, ...collections.skip(1)];
    notifyListeners();
  }

  Future<void> refreshCollections() async {
    final request = ++_collectionsRequest;
    _refreshAllInFlight = true;
    try {
      final favorites = await repository.getAllFavorite();
      final received = await repository.getAllMyReceived();
      final sent = await repository.getAllMySent();
      final custom = await repository.getCustomCollections();
      if (_disposed || request != _collectionsRequest) return;
      collections = [favorites, received, sent, ...custom];
      notifyListeners();
    } finally {
      if (request == _collectionsRequest) _refreshAllInFlight = false;
    }
  }

  void selectTab(int index) {
    selectedTab = index;
    notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    postcardChanges?.removeListener(_onPostcardChanged);
    super.dispose();
  }
}

class KeeperView extends StatelessWidget {
  const KeeperView({super.key, required this.viewModel});

  final KeeperViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, _) {
        final items = switch (viewModel.selectedTab) {
          0 => viewModel.regions,
          1 => viewModel.years,
          _ => viewModel.collections,
        };
        return PrimaryViewLayout(
          title: l10n.keeperTitle,
          children: [
            InputDecorator(
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
              ),
              child: Text(l10n.keeperSearch, style: bodyTextStyle),
            ),
            sectionVerticalSpace,
            Row(
              children: [
                for (final (index, label) in [
                  l10n.keeperRegion,
                  l10n.keeperYear,
                  l10n.keeperCollections,
                ].indexed)
                  Expanded(
                    child: TextButton(
                      key: ValueKey('keeper-tab-$index'),
                      style: collectionTabStyle(viewModel.selectedTab == index),
                      onPressed: () => viewModel.selectTab(index),
                      child: Text(
                        label,
                        style: TextStyle(
                          fontWeight: viewModel.selectedTab == index
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            Expanded(
              child: viewModel.loading
                  ? const Center(child: CircularProgressIndicator())
                  : items.isEmpty
                  ? const EmptyPostcardState(key: ValueKey('keeper-empty'))
                  : ListView.builder(
                      key: ValueKey('keeper-list-${viewModel.selectedTab}'),
                      itemCount: items.length,
                      itemBuilder: (context, index) {
                        final collection = items[index];
                        return CollectionListItem(
                          key: ValueKey(
                            'keeper-item-${viewModel.selectedTab}-${collection.id}',
                          ),
                          title: decodeCollectionName(collection, l10n),
                          subtitle: l10n.keeperCount(
                            collection.postcards.length,
                          ),
                          onTap: () => context.push(
                            collectionViewURI,
                            extra: collection,
                          ),
                        );
                      },
                    ),
            ),
          ],
        );
      },
    );
  }
}
