import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:postkeeper/data/models/location.dart';
import 'package:postkeeper/data/repositories/mock.dart';
import 'package:postkeeper/main.dart';
import 'package:postkeeper/ui/main_view/postcard_tab.dart';
import 'package:postkeeper/ui/postcard_edit_view/postcard_edit_view.dart';
import 'package:postkeeper/ui/postcard_view/postcard_view.dart';

import 'support/test_app.dart';

void main() {
  testWidgets('新增後返回首頁並在收藏中讀到新增資料', (tester) async {
    final store = MockDataStore();
    final postcards = MockPostcardRepository(store: store);
    await tester.pumpWidget(PostKeeperApp(
      postcardRepository: postcards,
      personRepository: MockPersonRepository(store: store),
      locationRepository: MockLocationRepository(store: store),
      placeSearchRepository: TestPlaceSearchRepository(),
    ));
    await tester.pumpAndSettle();
    final before = (await postcards.getAllPostcards()).postcards.length;
    await tester.tap(find.descendant(of: find.byKey(const ValueKey('main-quick-add-section')), matching: find.byType(TextButton)));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('postcard-edit-action')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const ValueKey('postcard-edit-title')), 'new title');
    await tester.tap(find.byKey(const ValueKey('postcard-edit-action')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('main-view')), findsOneWidget);
    final cards = (await postcards.getAllPostcards()).postcards;
    expect(cards.length, before + 1);
    expect(cards.any((card) => card.title == 'new title'), isTrue);
    await tester.pumpWidget(const SizedBox());
    store.dispose();
  });

  testWidgets('新增收到的明信片後首頁顯示最新資料', (tester) async {
    final store = MockDataStore();
    final postcards = MockPostcardRepository(store: store);
    final people = MockPersonRepository(store: store);
    await tester.pumpWidget(PostKeeperApp(
      postcardRepository: postcards,
      personRepository: people,
      locationRepository: MockLocationRepository(store: store),
      placeSearchRepository: TestPlaceSearchRepository(),
    ));
    await tester.pumpAndSettle();
    await tester.tap(find.descendant(
      of: find.byKey(const ValueKey('main-quick-add-section')),
      matching: find.byType(TextButton),
    ));
    await tester.pumpAndSettle();
    final edit = tester.widget<PostcardEditView>(
      find.byKey(const ValueKey('postcard-edit-view')),
    ).viewModel;
    edit.selectPerson(await people.getMyInfo(), sending: false);
    edit.selectDate(DateTime(2200, 1, 1), sending: false);
    await tester.tap(find.byKey(const ValueKey('postcard-edit-action')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const ValueKey('postcard-edit-title')), '新增明信片');
    await tester.tap(find.byKey(const ValueKey('postcard-edit-action')));
    await tester.pumpAndSettle();
    final card = tester.widget<PostcardSummary>(
      find.byKey(const ValueKey('main-received-content')),
    ).postcard;
    final saved = (await postcards.getLatestReceived())!;
    expect(card?.id, saved.id);
    expect(card?.title, '新增明信片');
    await tester.pumpWidget(const SizedBox());
    store.dispose();
  });

  testWidgets('新增寄出的明信片後首頁顯示最新資料', (tester) async {
    final store = MockDataStore();
    final postcards = MockPostcardRepository(store: store);
    final people = MockPersonRepository(store: store);
    await tester.pumpWidget(PostKeeperApp(
      postcardRepository: postcards,
      personRepository: people,
      locationRepository: MockLocationRepository(store: store),
      placeSearchRepository: TestPlaceSearchRepository(),
    ));
    await tester.pumpAndSettle();
    await tester.tap(find.descendant(
      of: find.byKey(const ValueKey('main-quick-add-section')),
      matching: find.byType(TextButton),
    ));
    await tester.pumpAndSettle();
    final edit = tester.widget<PostcardEditView>(
      find.byKey(const ValueKey('postcard-edit-view')),
    ).viewModel;
    edit.selectPerson(await people.getMyInfo(), sending: true);
    edit.selectDate(DateTime(2200, 1, 1), sending: true);
    await tester.tap(find.byKey(const ValueKey('postcard-edit-action')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const ValueKey('postcard-edit-title')), '新增明信片');
    await tester.tap(find.byKey(const ValueKey('postcard-edit-action')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('main-sent-tab')));
    await tester.pumpAndSettle();
    final card = tester.widget<PostcardSummary>(
      find.byKey(const ValueKey('main-sent-content')),
    ).postcard;
    final saved = (await postcards.getLatestSent())!;
    expect(card?.id, saved.id);
    expect(card?.title, '新增明信片');
    await tester.pumpWidget(const SizedBox());
    store.dispose();
  });

  testWidgets('修改後返回詳情並顯示更新後資料', (tester) async {
    final store = MockDataStore();
    final postcards = MockPostcardRepository(store: store);
    await tester.pumpWidget(PostKeeperApp(
      postcardRepository: postcards,
      personRepository: MockPersonRepository(store: store),
      locationRepository: MockLocationRepository(store: store),
      placeSearchRepository: TestPlaceSearchRepository(),
    ));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('main-received-content')));
    await tester.pumpAndSettle();
    final detail = find.byKey(const ValueKey('postcard-view'));
    final model = tester.widget<PostcardView>(detail).viewModel;
    await tester.tap(find.byKey(const ValueKey('postcard-edit-button')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('postcard-edit-action')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const ValueKey('postcard-edit-title')), 'edited title');
    await tester.tap(find.byKey(const ValueKey('postcard-edit-action')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('postcard-view')), findsOneWidget);
    expect(model.postcard.title, 'edited title');
    await tester.pumpWidget(const SizedBox());
    store.dispose();
  });
  testWidgets('寄件人與收件人地址各自詢問並保存選擇', (tester) async {
    final store = MockDataStore();
    final cards = MockPostcardRepository(store: store);
    await tester.pumpWidget(PostKeeperApp(
      postcardRepository: cards, personRepository: MockPersonRepository(store: store),
      locationRepository: MockLocationRepository(store: store), placeSearchRepository: TestPlaceSearchRepository(),
    ));
    await tester.pumpAndSettle();
    await tester.tap(find.descendant(of: find.byKey(const ValueKey('main-quick-add-section')), matching: find.byType(TextButton)));
    await tester.pumpAndSettle();
    final model = tester.widget<PostcardEditView>(find.byKey(const ValueKey('postcard-edit-view'))).viewModel;
    await tester.tap(find.byKey(const ValueKey('postcard-edit-action')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const ValueKey('postcard-edit-sender')), '寄件人');
    await tester.enterText(find.byKey(const ValueKey('postcard-edit-recipient')), '收件人');
    model.selectLocation(const Location(id: 'from', name: 'From', countryCode: 'TW'), sending: true);
    model.selectLocation(const Location(id: 'to', name: 'To', countryCode: 'JP'), sending: false);
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const ValueKey('postcard-edit-action')));
    await tester.tap(find.byKey(const ValueKey('postcard-edit-action')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('postcard-add-sender-address-dialog')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('postcard-add-sender-address-yes')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('postcard-add-recipient-address-dialog')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('postcard-add-recipient-address-no')));
    await tester.pumpAndSettle();
    final card = (await cards.getAllPostcards()).postcards.firstWhere((item) => item.sender.name == '寄件人');
    expect(card.sender.locations.map((item) => item.id), ['from']);
    expect(card.recipient.name, '收件人');
    expect(card.recipient.locations, isEmpty);
    expect(card.sendTo.id, 'to');
    await tester.pumpWidget(const SizedBox());
    store.dispose();
  });

  test('輸入既有姓名時重用人物，同名多筆需選擇', () async {
    final store = MockDataStore();
    final people = MockPersonRepository(store: store);
    final existing = await people.createPerson('同名');
    final model = PostcardEditViewModel(repository: MockPostcardRepository(store: store), personRepository: people);
    model.senderController.text = '同名';
    await model.resolveEnteredPeople();
    expect(model.sender?.id, existing.id);
    model.editPersonName('別名', sending: true);
    model.senderController.text = '同名';
    await people.createPerson('同名');
    await expectLater(model.resolveEnteredPeople(), throwsA(isA<Exception>()));
    model.dispose();
    store.dispose();
  });

}
