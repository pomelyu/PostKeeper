import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:postkeeper/data/services/database/database_schema.dart';
import 'package:postkeeper/data/services/database/postkeeper_database.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  test('升級資料庫時保留明信片與收藏關聯並允許雙面缺圖', () async {
    sqfliteFfiInit();
    final directory = await Directory.systemTemp.createTemp(
      'postkeeper_migration_',
    );
    final path = p.join(directory.path, 'test.sqlite');
    try {
      final old = await databaseFactoryFfi.openDatabase(
        path,
        options: OpenDatabaseOptions(
          version: 1,
          onCreate: (db, version) async {
            for (var sql in databaseSchema) {
              if (sql.startsWith('CREATE TABLE postcards (')) {
                sql = sql.replaceFirst(
                  '    updated_at INTEGER NOT NULL\n  )',
                  '    updated_at INTEGER NOT NULL,\n    CHECK (front_image_path IS NOT NULL OR back_image_path IS NOT NULL)\n  )',
                );
              }
              await db.execute(sql);
            }
          },
        ),
      );
      await old.insert('postcards', {
        'id': 'card',
        'orientation': 'landscape',
        'front_image_path': 'images/a.jpg',
        'created_at': 0,
        'updated_at': 0,
      });
      await old.insert('collections', {
        'id': 'album',
        'name': 'album',
        'created_at': 0,
        'updated_at': 0,
      });
      await old.insert('collection_postcards', {
        'collection_id': 'album',
        'postcard_id': 'card',
      });
      await old.close();
      final store = await PostKeeperDatabase.open(
        path: path,
        factory: databaseFactoryFfi,
      );
      final db = store.connection;
      expect(await db.query('collection_postcards'), hasLength(1));
      await db.update(
        'postcards',
        {'front_image_path': null},
        where: 'id = ?',
        whereArgs: ['card'],
      );
      expect((await db.query('postcards')).single['front_image_path'], isNull);
      expect(await db.rawQuery('PRAGMA foreign_key_check'), isEmpty);
      await store.close();
    } finally {
      await directory.delete(recursive: true);
    }
  });
}
