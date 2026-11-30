import 'package:postkeeper/domain/models/location.dart';

class LocationDeletionResult {
  const LocationDeletionResult({
    this.postcard = false,
    this.contact = false,
    this.notFound = false,
  });
  final bool postcard;
  final bool contact;
  final bool notFound;
  bool get deleted => !postcard && !contact && !notFound;
}

/// Reads saved local locations; separate from Google Places autocomplete.
abstract interface class LocationRepository {
  Future<LocationDeletionResult> deleteLocation(String id);
  Future<List<Location>> getAllLocations();
  Future<Location?> getLocationById(String id);
  Future<List<Location>> getLocationsByGooglePlaceId(String googlePlaceId);
}
