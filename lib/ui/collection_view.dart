import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:postkeeper/data/constants.dart';
import 'package:postkeeper/data/models/collection.dart';
import 'package:postkeeper/data/models/postcard.dart';
import 'package:postkeeper/data/models/postcard_change_event.dart';
import 'package:postkeeper/data/repositories/postcard_repository.dart';
import 'package:postkeeper/enums.dart';
import 'package:postkeeper/l10n/app_localizations.dart';
import 'package:postkeeper/ui/core/postcard_grid.dart';
import 'package:postkeeper/ui/core/secondary_view_layout.dart';
import 'package:postkeeper/ui/core/utils.dart';

class CollectionViewModel extends ChangeNotifier {
  CollectionViewModel({required this.collection, required this.repository, required this.postcardChanges})
      : postcards = collection.postcards {
    postcardChanges.addListener(_onPostcardChanged);
  }

  final Collection collection;
  final PostcardRepository repository;
  final ValueListenable<PostcardChangeEvent?> postcardChanges;
  List<Postcard> postcards;
  bool _disposed = false;
  int _revision = 0;

  void _onPostcardChanged() {
    final event = postcardChanges.value;
    if (event == null) return;
    if (event.changes.length == 1 && event.changes.contains(PostcardChange.favorite) && collection.id != favoriteCollectionId) return;
    refresh();
  }

  Future<void> refresh() async {
    final revision = ++_revision;
    final result = await _load();
    if (_disposed || revision != _revision) return;
    postcards = result;
    notifyListeners();
  }

  Future<List<Postcard>> _load() async {
    if (collection.type == CollectionType.system) {
      if (collection.id == allCollectionId) return (await repository.getAllPostcards()).postcards;
      if (collection.id == favoriteCollectionId) return (await repository.getAllFavorite()).postcards;
      if (collection.id == sentCollectionId) return (await repository.getAllMySent()).postcards;
      if (collection.id == receiveCollectionId) return (await repository.getAllMyReceived()).postcards;
    }
    if (collection.type == CollectionType.custom) {
      return (await repository.getCustomCollectionById(collection.id))?.postcards ?? [];
    }
    if (collection.type == CollectionType.region || collection.type == CollectionType.year) {
      final groups = collection.type == CollectionType.region
          ? await repository.getCollectionsByRegion()
          : await repository.getCollectionsByYear();
      return groups.where((group) => group.id == collection.id).firstOrNull?.postcards ?? [];
    }
    final cards = await Future.wait(
      collection.postcards.map((card) => repository.getPostcardById(card.id)),
    );
    return cards.whereType<Postcard>().toList();
  }


  @override
  void dispose() {
    _disposed = true;
    postcardChanges.removeListener(_onPostcardChanged);
    super.dispose();
  }
}

class CollectionView extends StatelessWidget {
  const CollectionView({super.key, required this.viewModel});

  final CollectionViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return SecondaryViewLayout(
      title: decodeCollectionName(viewModel.collection, AppLocalizations.of(context)),
      child: ListenableBuilder(
        listenable: viewModel,
        builder: (context, _) => PostcardGrid(postcards: viewModel.postcards),
      ),
    );
  }
}
