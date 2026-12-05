import 'package:postkeeper/constant.dart';
import 'package:postkeeper/data/country_code.dart';
import 'package:postkeeper/data/models/collection.dart';
import 'package:postkeeper/data/models/location.dart';
import 'package:postkeeper/data/models/person.dart';
import 'package:postkeeper/data/models/postcard.dart';
import 'package:postkeeper/data/models/postcard_draft.dart';
import 'package:postkeeper/data/services/postcard_image_service.dart';
import 'package:postkeeper/enums.dart';
import 'package:sqflite_common/sqlite_api.dart';

import 'postcard_repository.dart';
import 'sqlite_model_reader.dart';
import 'utils.dart';

class SqlitePostcardRepository implements PostcardRepository {
  const SqlitePostcardRepository({
    required this.database,
    required this.imageRoot,
  });

  final Database database;

  /// Persistent data directory; SQLite only contains paths relative to it.
  final String imageRoot;

  @override
  Future<Postcard> savePostcard(PostcardDraft draft) async {
    final id = draft.id ?? postcardId();
    final images = PostcardImageService(imageRoot);
    final created = <String>[];
    String? front;
    String? back;
    var committed = false;
    try {
      if (draft.frontImage != null) {
        front = await images.write(id, draft.frontImage!);
        created.add(front);
      }
      if (draft.backImage != null) {
        back = await images.write(id, draft.backImage!);
        created.add(back);
      }
      final oldPaths = await database.transaction((txn) async {
        final rows = await txn.query('postcards', where: 'id = ?', whereArgs: [id]);
        if (draft.id != null && rows.isEmpty) throw StateError('Postcard not found: $id');
        final old = rows.isEmpty ? null : rows.single;
        final now = DateTime.now().toUtc().millisecondsSinceEpoch;
        Future<String?> locationId(Location? location) async {
          if (location == null || location.id == dummyLocationId) return null;
          final byId = await txn.query('locations', columns: ['id'], where: 'id = ?', whereArgs: [location.id]);
          if (byId.isNotEmpty) return location.id;
          if (location.googlePlaceId != null) {
            final byPlace = await txn.query('locations', columns: ['id'], where: 'google_place_id = ?', whereArgs: [location.googlePlaceId]);
            if (byPlace.isNotEmpty) return byPlace.first['id'] as String;
          }
          await txn.insert('locations', {
            'id': location.id, 'google_place_id': location.googlePlaceId,
            'name': location.name, 'country_code': location.countryCode.isEmpty ? null : location.countryCode,
            'address': location.address, 'latitude': location.latitude, 'longitude': location.longitude,
            'created_at': now, 'updated_at': now,
          });
          return location.id;
        }
        Future<String?> personId(Person? person, String name) async {
          if (person != null && person.id != dummyPersonId) return person.id;
          final trimmed = name.trim();
          if (trimmed.isEmpty) return null;
          final newId = postcardId();
          await txn.insert('persons', {'id': newId, 'name': trimmed, 'created_at': now, 'updated_at': now});
          return newId;
        }
        final senderId = await personId(draft.sender, draft.senderName);
        final recipientId = await personId(draft.recipient, draft.recipientName);
        final fromId = await locationId(draft.sendFrom);
        final toId = await locationId(draft.sendTo);
        Future<void> addAddress(String? personId, String? locationId) async {
          if (personId == null || locationId == null) return;
          final existing = await txn.query('person_locations', where: 'person_id = ? AND location_id = ?', whereArgs: [personId, locationId]);
          if (existing.isNotEmpty) return;
          final rows = await txn.query('person_locations', where: 'person_id = ?', whereArgs: [personId], orderBy: 'sort_order DESC', limit: 1);
          await txn.insert('person_locations', {'person_id': personId, 'location_id': locationId, 'sort_order': rows.isEmpty ? 0 : (rows.first['sort_order'] as int) + 1});
          await txn.update('persons', {'updated_at': now}, where: 'id = ?', whereArgs: [personId]);
        }
        if (draft.addSenderLocation) await addAddress(senderId, fromId);
        if (draft.addRecipientLocation) await addAddress(recipientId, toId);
        String? date(DateTime? value) => value == null ? null :
            '${value.year.toString().padLeft(4, '0')}-${value.month.toString().padLeft(2, '0')}-${value.day.toString().padLeft(2, '0')}';
        final values = <String, Object?>{
          'orientation': draft.orientation.name,
          'title': draft.title.trim().isEmpty ? null : draft.title.trim(),
          'notes': draft.notes,
          'sender_id': senderId,
          'recipient_id': recipientId,
          'send_from_id': fromId,
          'send_to_id': toId,
          'sent_at': date(draft.sentAt), 'received_at': date(draft.receivedAt),
          'front_image_path': front ?? (draft.removeFrontImage ? null : old?['front_image_path']),
          'back_image_path': back ?? (draft.removeBackImage ? null : old?['back_image_path']),
          'updated_at': now,
        };
        if (old == null) {
          await txn.insert('postcards', {'id': id, 'created_at': now, ...values});
        } else {
          await txn.update('postcards', values, where: 'id = ?', whereArgs: [id]);
        }
        return <String>[
          if ((front != null || draft.removeFrontImage) && old?['front_image_path'] != null) old!['front_image_path'] as String,
          if ((back != null || draft.removeBackImage) && old?['back_image_path'] != null) old!['back_image_path'] as String,
        ];
      });
      committed = true;
      for (final path in oldPaths.toSet()) {
        final stillUsed = await database.query('postcards', columns: ['id'], where: 'front_image_path = ? OR back_image_path = ?', whereArgs: [path, path], limit: 1);
        if (stillUsed.isEmpty) {
          try { await images.delete(path); } catch (_) { /* Cleanup can be retried later. */ }
        }
      }
    } catch (_) {
      if (!committed) {
        for (final path in created) {
          try { await images.delete(path); } catch (_) { /* Preserve the original failure. */ }
        }
      }
      rethrow;
    }
    return (await getPostcardById(id))!;
  }

  Future<List<Postcard>> _read({
    String? where,
    List<Object?>? args,
    String orderBy = 'sent_at, id',
    int? limit,
  }) => database.transaction((txn) async {
    final rows = await txn.query(
      'postcards',
      where: where,
      whereArgs: args,
      orderBy: orderBy,
      limit: limit,
    );
    return SqliteModelReader(txn).postcards(rows, imageRoot: imageRoot);
  });

  Collection _system(String id, String name, List<Postcard> cards) =>
      Collection(
        id: id,
        name: name,
        type: CollectionType.system,
        postcards: cards,
      );

  @override
  Future<Collection> getAllPostcards() async =>
      _system(allCollectionId, 'All', await _read());

  @override
  Future<Collection> getAllMySent() async => _system(
    sentCollectionId,
    'My Sent',
    await _read(where: 'sender_id = ?', args: [myId]),
  );

  @override
  Future<Collection> getAllMyReceived() async => _system(
    receiveCollectionId,
    'My Received',
    await _read(where: 'recipient_id = ?', args: [myId]),
  );

  @override
  Future<Collection> getAllFavorite() async => _system(
    favoriteCollectionId,
    'Favorite',
    await _read(where: 'is_favorite = ?', args: [1]),
  );

  @override
  Future<Postcard?> getLatestSent() async {
    final rows = await _read(
      where: 'sender_id = ? AND sent_at IS NOT NULL',
      args: [myId],
      orderBy: 'sent_at DESC, id',
      limit: 1,
    );
    return rows.firstOrNull;
  }

  @override
  Future<Postcard?> getLatestReceived() async {
    final rows = await _read(
      where: 'recipient_id = ? AND received_at IS NOT NULL',
      args: [myId],
      orderBy: 'received_at DESC, id',
      limit: 1,
    );
    return rows.firstOrNull;
  }

  @override
  Future<void> setFavorite(String id, bool isFavorite) async {
    final count = await database.update(
      'postcards',
      {'is_favorite': isFavorite ? 1 : 0},
      where: 'id = ?',
      whereArgs: [id],
    );
    if (count == 0) throw StateError('Postcard not found: $id');
  }

  @override
  Future<Postcard?> getPostcardById(String id) async =>
      (await _read(where: 'id = ?', args: [id])).firstOrNull;

  @override
  Future<List<Collection>> getCollectionsByRegion() async {
    final groups = groupCardsBy(
      await _read(),
      (card) => CountryCode.getRegion(card.sendFrom.countryCode),
    );
    final keys = groups.keys.toList()..sort();
    return [
      for (final key in keys)
        Collection(
          id: key,
          name: key,
          type: CollectionType.region,
          postcards: groups[key]!,
        ),
    ];
  }

  @override
  Future<List<Collection>> getCollectionsByYear() async {
    final groups = groupCardsBy(
      await _read(),
      (card) => card.sentAt?.year.toString() ?? '000',
    );
    final keys = groups.keys.toList()..sort((a, b) => b.compareTo(a));
    return [
      for (final key in keys)
        Collection(
          id: key,
          name: key,
          type: CollectionType.year,
          postcards: groups[key]!,
        ),
    ];
  }

  Future<List<Collection>> _customCollections({String? id}) =>
      database.transaction((txn) async {
        final rows = await txn.query(
          'collections',
          where: id == null ? null : 'id = ?',
          whereArgs: id == null ? null : [id],
          orderBy: 'created_at, id',
        );
        if (rows.isEmpty) return [];
        final cardRows = await txn.rawQuery('''
          SELECT p.*, cp.collection_id AS member_collection_id
          FROM collection_postcards cp JOIN postcards p ON p.id = cp.postcard_id
          ${id == null ? '' : 'WHERE cp.collection_id = ?'}
          ORDER BY p.sent_at, p.id
        ''', id == null ? [] : [id]);
        final cards = await SqliteModelReader(txn)
            .postcards(cardRows, imageRoot: imageRoot);
        final members = <String, List<Postcard>>{};
        for (var i = 0; i < cards.length; i++) {
          members
              .putIfAbsent(
                cardRows[i]['member_collection_id'] as String,
                () => [],
              )
              .add(cards[i]);
        }
        return [
          for (final row in rows)
            Collection(
              id: row['id'] as String,
              name: row['name'] as String,
              type: CollectionType.custom,
              postcards: members[row['id']] ?? [],
            ),
        ];
      });

  @override
  Future<List<Collection>> getCustomCollections() => _customCollections();

  @override
  Future<Collection?> getCustomCollectionById(String id) async =>
      (await _customCollections(id: id)).firstOrNull;

  @override
  Future<List<Postcard>> searchPostcards(String query) {
    final term = query.trim();
    if (term.isEmpty) return _read();
    // Treat SQL LIKE wildcard characters as literal user input.
    final pattern =
        '%${term.replaceAll('\\', '\\\\').replaceAll('%', '\\%').replaceAll('_', '\\_')}%';
    return _read(
      where: r'''
        id IN (
          SELECT p.id FROM postcards p
          LEFT JOIN persons sender ON sender.id = p.sender_id
          LEFT JOIN persons recipient ON recipient.id = p.recipient_id
          LEFT JOIN locations origin ON origin.id = p.send_from_id
          LEFT JOIN locations destination ON destination.id = p.send_to_id
          WHERE p.title LIKE ? ESCAPE '\' OR p.notes LIKE ? ESCAPE '\'
            OR sender.name LIKE ? ESCAPE '\' OR recipient.name LIKE ? ESCAPE '\'
            OR origin.name LIKE ? ESCAPE '\' OR origin.address LIKE ? ESCAPE '\'
            OR destination.name LIKE ? ESCAPE '\' OR destination.address LIKE ? ESCAPE '\'
        )
      ''',
      args: List.filled(8, pattern),
    );
  }
}
