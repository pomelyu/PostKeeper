import 'package:postkeeper/data/repositories/location_repository.dart';
import 'package:postkeeper/data/repositories/mock.dart';
import 'package:postkeeper/data/repositories/place_search_repository.dart';
import 'package:postkeeper/domain/models/location.dart';
import 'package:postkeeper/domain/models/place_suggestion.dart';
import 'package:postkeeper/main.dart';

PostKeeperApp createTestApp() => PostKeeperApp(
  postcardRepository: MockPostcardRepository(),
  personRepository: MockPersonRepository(),
  placeSearchRepository: TestPlaceSearchRepository(),
  locationRepository: TestLocalLocationRepository(),
);

class TestPlaceSearchRepository implements PlaceSearchRepository {
  @override
  Future<List<PlaceSuggestion>> search(String query, String sessionId) async =>
      [];

  @override
  Future<Location> select(PlaceSuggestion suggestion, String sessionId) async =>
      throw StateError('No test place selected');

  @override
  Future<void> endSession(String sessionId) async {}
}

class TestLocalLocationRepository implements LocationRepository {
  final List<Location> locations = [];
  @override
  Future<List<Location>> getAllLocations() async => List.of(locations);
  @override
  Future<Location?> getLocationById(String id) async => locations.where((location) => location.id == id).firstOrNull;
  @override
  Future<List<Location>> getLocationsByGooglePlaceId(String id) async => locations.where((location) => location.googlePlaceId == id).toList();
  @override
  Future<LocationDeletionResult> deleteLocation(String id) async {
    locations.removeWhere((location) => location.id == id);
    return const LocationDeletionResult();
  }
}
