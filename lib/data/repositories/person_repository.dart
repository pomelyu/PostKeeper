import 'package:postkeeper/data/models/location.dart';
import 'package:postkeeper/data/models/person.dart';

enum DeletePersonResult { deleted, referenced, notFound, protected }

abstract interface class PersonRepository {
  Future<Person> createPerson(String name);
  Future<DeletePersonResult> deletePerson(String id);
  Future<void> updateName(String id, String name);
  Future<void> removeLocation(String id, String locationId);
  Future<void> addLocation(String id, Location location);

  Future<List<Person>> getAllUsers();
  Future<Person> getMyInfo();
  Future<Person?> getPersonById(String id);
}
