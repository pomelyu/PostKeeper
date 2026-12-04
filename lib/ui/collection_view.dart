import 'package:flutter/material.dart';
import 'package:postkeeper/data/constants.dart';
import 'package:postkeeper/data/models/collection.dart';
import 'package:postkeeper/data/models/postcard.dart';
import 'package:postkeeper/data/repositories/postcard_repository.dart';
import 'package:postkeeper/l10n/app_localizations.dart';
import 'package:postkeeper/ui/core/postcard_grid.dart';
import 'package:postkeeper/ui/core/secondary_view_layout.dart';
import 'package:postkeeper/ui/core/utils.dart';

class CollectionView extends StatelessWidget {
  const CollectionView({
    super.key,
    required this.collection,
    required this.repository,
    required this.collectionChanges,
  });

  final Collection collection;
  final PostcardRepository repository;
  final Listenable collectionChanges;

  Future<List<Postcard>> _load() async {
    if (collection.id == favoriteCollectionId) {
      return (await repository.getAllFavorite()).postcards;
    }
    final cards = await Future.wait(
      collection.postcards.map((card) => repository.getPostcardById(card.id)),
    );
    return cards.whereType<Postcard>().toList();
  }

  @override
  Widget build(BuildContext context) {
    return SecondaryViewLayout(
      title: decodeCollectionName(collection, AppLocalizations.of(context)),
      child: ListenableBuilder(
        listenable: collectionChanges,
        builder: (context, _) => FutureBuilder<List<Postcard>>(
          future: _load(),
          initialData: collection.postcards,
          builder: (context, snapshot) =>
              PostcardGrid(postcards: snapshot.data ?? collection.postcards),
        ),
      ),
    );
  }
}
