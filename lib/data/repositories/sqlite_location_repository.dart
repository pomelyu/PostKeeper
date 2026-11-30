import 'package:postkeeper/domain/models/location.dart';
import 'package:sqflite_common/sqlite_api.dart';

import 'location_repository.dart';
import 'sqlite_model_reader.dart';

class SqliteLocationRepository implements LocationRepository {
  const SqliteLocationRepository({required this.database});

  final Database database;

  @override
  Future<LocationDeletionResult> deleteLocation(String id) =>
      database.transaction((txn) async {
        final locations = await txn.query(
          'locations',
          columns: ['id'],
          where: 'id = ?',
          whereArgs: [id],
          limit: 1,
        );
        if (locations.isEmpty) {
          return const LocationDeletionResult(notFound: true);
        }
        final postcards = await txn.query(
          'postcards',
          columns: ['id'],
          where: 'send_from_id = ? OR send_to_id = ?',
          whereArgs: [id, id],
          limit: 1,
        );
        final contacts = await txn.query(
          'person_locations',
          columns: ['person_id'],
          where: 'location_id = ?',
          whereArgs: [id],
          limit: 1,
        );
        if (postcards.isNotEmpty || contacts.isNotEmpty) {
          return LocationDeletionResult(
            postcard: postcards.isNotEmpty,
            contact: contacts.isNotEmpty,
          );
        }
        await txn.delete('locations', where: 'id = ?', whereArgs: [id]);
        return const LocationDeletionResult();
      });

  @override
  Future<List<Location>> getAllLocations() async => [
    for (final row in await database.query('locations', orderBy: 'id'))
      SqliteModelReader(database).location(row),
  ];

  @override
  Future<Location?> getLocationById(String id) async {
    final rows = await database.query(
      'locations',
      where: 'id = ?',
      whereArgs: [id],
    );
    return rows.isEmpty
        ? null
        : SqliteModelReader(database).location(rows.single);
  }

  @override
  Future<List<Location>> getLocationsByGooglePlaceId(
    String googlePlaceId,
  ) async => [
    for (final row in await database.query(
      'locations',
      where: 'google_place_id = ?',
      whereArgs: [googlePlaceId],
      orderBy: 'id',
    ))
      SqliteModelReader(database).location(row),
  ];
}
