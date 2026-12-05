import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:postkeeper/data/models/location.dart';
import 'package:postkeeper/data/models/person.dart';
import 'package:postkeeper/data/models/postcard_draft.dart';
import 'package:postkeeper/data/repositories/sqlite_postcard_repository.dart';
import 'package:postkeeper/data/services/database/postkeeper_database.dart';
import 'package:postkeeper/enums.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(sqfliteFfiInit);
  test('新增與修改明信片會持久保存圖片、資料及收藏狀態', () async {
    final dir = await Directory.systemTemp.createTemp('postcard_save_test_');
    final path = p.join(dir.path, 'data.sqlite');
    final image = base64Decode('iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mNk+A8AAQUBAScY42YAAAAASUVORK5CYII=');
    var store = await PostKeeperDatabase.open(path: path, factory: databaseFactoryFfi);
    try {
      var repo = SqlitePostcardRepository(database: store.connection, imageRoot: dir.path);
      final created = await repo.savePostcard(PostcardDraft(orientation: PostcardOrientation.portrait, title: 'First', notes: 'note', frontImage: image, sendFrom: const Location(id: 'place', name: 'Place', countryCode: 'TW'), sentAt: DateTime(2025, 2, 3)));
      expect(await File(created.frontImagePath).exists(), isTrue);
      expect(created.sendFrom.id, 'place');
      await repo.setFavorite(created.id, true);
      final updated = await repo.savePostcard(PostcardDraft(id: created.id, orientation: PostcardOrientation.landscape, title: 'Updated', notes: '', removeFrontImage: true));
      expect(updated.isFavorite, isTrue);
      expect(updated.frontImagePath, isEmpty);
      expect(await File(created.frontImagePath).exists(), isFalse);
      await store.close();
      store = await PostKeeperDatabase.open(path: path, factory: databaseFactoryFfi);
      repo = SqlitePostcardRepository(database: store.connection, imageRoot: dir.path);
      final restored = await repo.getPostcardById(created.id);
      expect(restored!.orientation, PostcardOrientation.landscape);
      expect(restored.title, 'Updated');
      expect(restored.isFavorite, isTrue);
      expect(restored.frontImagePath, isEmpty);
    } finally {
      await store.close();
      await dir.delete(recursive: true);
    }
  });

  test('自動建立雙方人物並依個別決定加入地址', () async {
    final dir = await Directory.systemTemp.createTemp('postcard_contacts_');
    final store = await PostKeeperDatabase.open(path: p.join(dir.path, 'data.sqlite'), factory: databaseFactoryFfi);
    try {
      final repo = SqlitePostcardRepository(database: store.connection, imageRoot: dir.path);
      final card = await repo.savePostcard(const PostcardDraft(
        orientation: PostcardOrientation.landscape, title: '', notes: '',
        senderName: '寄件人', recipientName: '收件人',
        sendFrom: Location(id: 'from', name: '寄件地', countryCode: 'TW'),
        sendTo: Location(id: 'to', name: '收件地', countryCode: 'JP'),
        addSenderLocation: true, addRecipientLocation: false,
      ));
      expect(card.sender.name, '寄件人');
      expect(card.recipient.name, '收件人');
      expect(card.sender.locations.map((item) => item.id), ['from']);
      expect(card.recipient.locations, isEmpty);
      expect(card.sendTo.id, 'to');
      final again = await repo.savePostcard(PostcardDraft(
        id: card.id, orientation: card.orientation, title: '', notes: '',
        sender: card.sender, recipient: card.recipient, sendFrom: card.sendFrom,
        sendTo: card.sendTo, addSenderLocation: true, addRecipientLocation: true,
      ));
      expect(again.sender.locations.map((item) => item.id), ['from']);
      expect(again.recipient.locations.map((item) => item.id), ['to']);
    } finally {
      await store.close();
      await dir.delete(recursive: true);
    }
  });

  test('交易失敗時清除新圖片並保留原本資料', () async {
    final dir = await Directory.systemTemp.createTemp('postcard_save_failure_');
    final store = await PostKeeperDatabase.open(path: p.join(dir.path, 'data.sqlite'), factory: databaseFactoryFfi);
    try {
      final repo = SqlitePostcardRepository(database: store.connection, imageRoot: dir.path);
      final created = await repo.savePostcard(const PostcardDraft(orientation: PostcardOrientation.landscape, title: '', notes: ''));
      final image = base64Decode('iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mNk+A8AAQUBAScY42YAAAAASUVORK5CYII=');
      await expectLater(repo.savePostcard(PostcardDraft(id: created.id, orientation: PostcardOrientation.portrait, title: 'changed', notes: '', frontImage: image, sender: const Person(id: 'missing', name: 'missing', locations: []))), throwsA(anything));
      final restored = await repo.getPostcardById(created.id);
      expect(restored!.orientation, PostcardOrientation.landscape);
      expect(restored.frontImagePath, isEmpty);
      final imageDir = Directory(p.join(dir.path, 'images'));
      expect(await imageDir.list(recursive: true).where((item) => item is File).toList(), isEmpty);
    } finally {
      await store.close();
      await dir.delete(recursive: true);
    }
  });
}
