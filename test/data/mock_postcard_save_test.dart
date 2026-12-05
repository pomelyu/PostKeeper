import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:postkeeper/data/models/location.dart';
import 'package:postkeeper/data/models/postcard_draft.dart';
import 'package:postkeeper/data/repositories/mock.dart';
import 'package:postkeeper/enums.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('mock 自動新增人物並分別處理地址', () async {
    final store = MockDataStore();
    try {
      final repo = MockPostcardRepository(store: store);
      final card = await repo.savePostcard(const PostcardDraft(
        orientation: PostcardOrientation.landscape, title: '', notes: '',
        senderName: '寄件人', recipientName: '收件人',
        sendFrom: Location(id: 'from', name: '寄件地', countryCode: 'TW'),
        sendTo: Location(id: 'to', name: '收件地', countryCode: 'JP'),
        addSenderLocation: true,
      ));
      expect(card.sender.name, '寄件人');
      expect(card.recipient.name, '收件人');
      expect(card.sender.locations.map((item) => item.id), ['from']);
      expect(card.recipient.locations, isEmpty);
      expect(card.sendTo.id, 'to');
    } finally { store.dispose(); }
  });

  test('mock 新增修改及移除圖片會更新共用資料與引用檢查', () async {
    final store = MockDataStore();
    final cards = MockPostcardRepository(store: store);
    final people = MockPersonRepository(store: store);
    final person = await people.createPerson('寄件人');
    final bytes = base64Decode('iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mNk+A8AAQUBAScY42YAAAAASUVORK5CYII=');
    try {
      final card = await cards.savePostcard(PostcardDraft(orientation: PostcardOrientation.landscape, title: 'first', notes: '', sender: person, frontImage: bytes));
      expect(await File(card.frontImagePath).exists(), isTrue);
      expect((await cards.getAllPostcards()).postcards.any((item) => item.id == card.id), isTrue);
      expect((await people.deletePerson(person.id)).name, 'referenced');
      final changed = await cards.savePostcard(PostcardDraft(id: card.id, orientation: PostcardOrientation.portrait, title: 'second', notes: '', sender: person, removeFrontImage: true));
      expect(changed.frontImagePath, isEmpty);
      expect(await File(card.frontImagePath).exists(), isFalse);
      expect((await cards.getPostcardById(card.id))!.title, 'second');
    } finally {
      store.dispose();
    }
  });
}
