import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:postkeeper/data/repositories/mock.dart';
import 'package:postkeeper/domain/models/location.dart';
import 'package:postkeeper/main.dart';

import 'support/test_app.dart';

void main() {
  testWidgets('所有地點可從使用者頁進入，刪除需確認並可返回', (tester) async {
    final saved = TestLocalLocationRepository();
    saved.locations.add(const Location(id: 'one', name: 'One', countryCode: 'TW'));
    await tester.pumpWidget(PostKeeperApp(
      postcardRepository: MockPostcardRepository(),
      personRepository: MockPersonRepository(),
      placeSearchRepository: TestPlaceSearchRepository(),
      locationRepository: saved,
    ));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('nav-user')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('user-locations')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('location-list-view')), findsOneWidget);
    expect(find.byKey(const ValueKey('location-location-one')), findsOneWidget);
    expect(find.byKey(const ValueKey('contact-add-address')), findsNothing);
    final delete = find.byKey(const ValueKey('location-delete-address-one'));
    await tester.tap(delete);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('location-delete-cancel')));
    await tester.pumpAndSettle();
    expect(saved.locations, hasLength(1));
    await tester.tap(delete);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('location-delete-confirm')));
    await tester.pumpAndSettle();
    expect(saved.locations, isEmpty);
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('user-view')), findsOneWidget);
  });
}
