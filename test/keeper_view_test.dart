import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:postkeeper/constant.dart';
import 'package:postkeeper/data/repositories/mock.dart';
import 'package:postkeeper/ui/collection_view.dart';
import 'package:postkeeper/ui/keeper_view.dart';

import 'support/test_app.dart';

void main() {
  test('更新收藏夾時保留地區與年份資料', () async {
    final repository = MockPostcardRepository();
    final viewModel = KeeperViewModel(repository: repository);
    await viewModel.initialize();
    final regions = viewModel.regions;
    final years = viewModel.years;
    final oldCollections = viewModel.collections;
    final card = (await repository.getAllPostcards()).postcards.first;

    await repository.setFavorite(card.id, !card.isFavorite);
    await viewModel.refreshCollections();

    expect(viewModel.regions, same(regions));
    expect(viewModel.years, same(years));
    expect(viewModel.collections, isNot(same(oldCollections)));
    final favorites = viewModel.collections.firstWhere(
      (collection) => collection.id == favoriteCollectionId,
    );
    expect(favorites.postcards.any((item) => item.id == card.id), !card.isFavorite);
    expect(
      viewModel.collections.map((collection) => collection.id),
      oldCollections.map((collection) => collection.id),
    );
    viewModel.dispose();
  });

  testWidgets('收藏頁各分頁可開啟選取的收藏夾並返回', (
    tester,
  ) async {
    await tester.pumpWidget(createTestApp());
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('nav-keeper')));
    await tester.pumpAndSettle();

    for (final (tab, id) in [
      (0, '142'),
      (1, '2025'),
      (2, favoriteCollectionId),
      (2, 'custom-japan'),
    ]) {
      await tester.tap(find.byKey(ValueKey('keeper-tab-$tab')));
      await tester.pumpAndSettle();
      final item = find.byKey(ValueKey('keeper-item-$tab-$id'));
      final keeper = tester.widget<KeeperView>(
        find.byKey(const ValueKey('keeper-view')),
      );
      final source = switch (tab) {
        0 => keeper.viewModel.regions,
        1 => keeper.viewModel.years,
        _ => keeper.viewModel.collections,
      }.firstWhere((collection) => collection.id == id);
      await tester.ensureVisible(item);
      await tester.tap(item);
      await tester.pumpAndSettle();
      final collection = tester
          .widget<CollectionView>(find.byKey(const ValueKey('collection-view')))
          .viewModel.collection;
      expect(collection, same(source));
      expect(collection.id, id);
      expect(collection.postcards, isNotEmpty);
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.byKey(ValueKey('keeper-list-$tab')), findsOneWidget);
    }
  });
}
