import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:postkeeper/data/constants.dart';
import 'package:postkeeper/data/country_code.dart';
import 'package:postkeeper/data/models/collection.dart';
import 'package:postkeeper/data/models/location.dart';
import 'package:postkeeper/data/models/person.dart';
import 'package:postkeeper/data/models/postcard.dart';
import 'package:postkeeper/data/models/postcard_draft.dart';
import 'package:postkeeper/data/services/postcard_image_service.dart';
import 'package:postkeeper/enums.dart';

import './location_repository.dart';
import './person_repository.dart';
import './postcard_repository.dart';
import './utils.dart';

const _home = Location(id: '_mock_home', name: '家', countryCode: 'TW', latitude: 22.6273, longitude: 120.3014);
const _kaohsiung = Location(id: '_mock_kaohsiung', name: '高雄', countryCode: 'TW', latitude: 22.6273, longitude: 120.3014);
const _taipei = Location(id: '_mock_taipei', name: '台北', countryCode: 'TW', latitude: 25.0330, longitude: 121.5654);
const _tokyo = Location(id: '_mock_tokyo', name: '東京', countryCode: 'JP', latitude: 35.6762, longitude: 139.6503);
const _lisbon = Location(id: '_mock_lisbon', name: '里斯本', countryCode: 'PT', latitude: 38.7223, longitude: -9.1393);
const _kyoto = Location(id: '_mock_kyoto', name: '京都', countryCode: 'JP', latitude: 35.0116, longitude: 135.7681);
const _porto = Location(id: '_mock_porto', name: '波多', countryCode: 'PT', latitude: 41.1579, longitude: -8.6291);
const _vancouver = Location(id: '_mock_vancouver', name: '溫哥華', countryCode: 'CA', latitude: 49.2827, longitude: -123.1207);

const _me = Person(id: myId, name: '我', locations: [_home]);
const _friend1 = Person(id: '_mock_friend-000', name: '朋友1', locations: [_kyoto, _kaohsiung]);
const _friend2 = Person(id: '_mock_friend-001', name: '朋友2', locations: [_kaohsiung]);
const _friend3 = Person(id: '_mock_friend-002', name: '朋友3', locations: [_vancouver]);

final Postcard _sent1 = Postcard(
  id: '_mock_postcard_sent-001',
  isFavorite: false,
  orientation: PostcardOrientation.landscape,
  createdAt: DateTime(2026, 09, 25),
  updatedAt: DateTime(2026, 09, 30),
  frontImagePath: '',
  backImagePath: '',
  sender: _me,
  sendFrom: _vancouver,
  recipient: _friend2,
  sendTo: _kaohsiung,
  sentAt: DateTime(2026, 09, 20),
  receivedAt: DateTime(2026, 09, 25),
);

final Postcard _sent2 = Postcard(
  id: '_mock_postcard_sent-002',
  isFavorite: true,
  orientation: PostcardOrientation.portrait,
  createdAt: DateTime(2025, 05, 25),
  updatedAt: DateTime(2025, 05, 30),
  frontImagePath: '',
  backImagePath: '',
  title: '波多夕陽',
  sender: _me,
  sendFrom: _porto,
  recipient: _me,
  sendTo: _home,
  sentAt: DateTime(2025, 05, 20),
  receivedAt: DateTime(2025, 05, 25),
);

final Postcard _sent3 = Postcard(
  id: '_mock_postcard_sent-003',
  isFavorite: true,
  orientation: PostcardOrientation.landscape,
  createdAt: DateTime(2025, 07, 25),
  updatedAt: DateTime(2025, 07, 30),
  frontImagePath: '',
  backImagePath: '',
  title: '日本祭典',
  sender: _me,
  sendFrom: _kyoto,
  recipient: dummyPerson,
  sendTo: dummyLocation,
  sentAt: DateTime(2025, 07, 20),
  receivedAt: DateTime(2025, 07, 25),
);

final Postcard _received1 = Postcard(
  id: '_mock_postcard_received-001',
  isFavorite: true,
  orientation: PostcardOrientation.portrait,
  createdAt: DateTime(2026, 10, 05),
  updatedAt: DateTime(2026, 10, 18),
  frontImagePath: '',
  backImagePath: '',
  title: '京都賞楓',
  sender: _friend1,
  sendFrom: _kyoto,
  recipient: _me,
  sendTo: _home,
  sentAt: DateTime(2026, 10, 01),
  receivedAt: DateTime(2026, 10, 05),
  notes: "秋天的京都，是一年之中最令人著迷的季節。漫步在清水寺與嵐山之間，"
  "楓葉染紅了古老的寺院與街道，陽光穿過枝葉，灑落一地金黃。沿著石板小徑緩緩前行，偶爾停下腳步，欣賞紅葉與古寺交織的風景。"
  "傍晚坐進街角的茶屋，品嚐一杯溫熱的抹茶，感受京都獨有的寧靜與浪漫。希望能將這份秋日的美好，永遠收藏在回憶裡。"
);

final Postcard _received2 = Postcard(
  id: '_mock_postcard_received-002',
  isFavorite: false,
  orientation: PostcardOrientation.landscape,
  createdAt: DateTime(2024, 12, 05),
  updatedAt: DateTime(2024, 12, 18),
  frontImagePath: '',
  backImagePath: '',
  title: '北美滑雪',
  sender: _friend3,
  sendFrom: _vancouver,
  recipient: _me,
  sendTo: _home,
  sentAt: DateTime(2024, 12, 01),
  receivedAt: DateTime(2024, 12, 05),
);

final Postcard _received3 = Postcard(
  id: '_mock_postcard_received-003',
  isFavorite: false,
  orientation: PostcardOrientation.landscape,
  createdAt: DateTime(2026, 11, 04),
  updatedAt: DateTime(2026, 11, 04),
  frontImagePath: '',
  backImagePath: '',
  title: '里斯本電車',
  sender: _friend1,
  sendFrom: _lisbon,
  recipient: _me,
  sendTo: _home,
  sentAt: DateTime(2026, 11, 03),
  receivedAt: DateTime(2026, 11, 04),
);

final Postcard _received4 = Postcard(
  id: '_mock_postcard_received-004',
  isFavorite: false,
  orientation: PostcardOrientation.landscape,
  createdAt: DateTime(2026, 11, 05),
  updatedAt: DateTime(2026, 11, 05),
  frontImagePath: '',
  backImagePath: '',
  title: '東京散步',
  sender: _friend1,
  sendFrom: _tokyo,
  recipient: _me,
  sendTo: _home,
  sentAt: DateTime(2026, 11, 04),
  receivedAt: DateTime(2026, 11, 05),
);

final Postcard _received5 = Postcard(
  id: '_mock_postcard_received-005',
  isFavorite: false,
  orientation: PostcardOrientation.landscape,
  createdAt: DateTime(2026, 11, 06),
  updatedAt: DateTime(2026, 11, 06),
  frontImagePath: '',
  backImagePath: '',
  title: '台北街景',
  sender: _friend2,
  sendFrom: _taipei,
  recipient: _me,
  sendTo: _home,
  sentAt: DateTime(2026, 11, 05),
  receivedAt: DateTime(2026, 11, 06),
);

final Postcard _received6 = Postcard(
  id: '_mock_postcard_received-006',
  isFavorite: false,
  orientation: PostcardOrientation.landscape,
  createdAt: DateTime(2026, 11, 07),
  updatedAt: DateTime(2026, 11, 07),
  frontImagePath: '',
  backImagePath: '',
  title: '高雄港灣',
  sender: _friend2,
  sendFrom: _kaohsiung,
  recipient: _me,
  sendTo: _home,
  sentAt: DateTime(2026, 11, 06),
  receivedAt: DateTime(2026, 11, 07),
);

final List<Postcard> allCards = [_sent1, _sent2, _sent3, _received1, _received2, _received3, _received4, _received5, _received6]
  ..sort((a, b) {
    final aDate = a.sentAt;
    final bDate = b.sentAt;

    if (aDate == null && bDate == null) return 0;
    if (aDate == null) return -1;
    if (bDate == null) return 1;

    return aDate.compareTo(bDate);
  });

final List<Collection> mockCustomCollections = [
  Collection(id: 'custom-travel', type: CollectionType.custom, name: '旅行回憶', postcards: [_sent1, _received2]),
  Collection(id: 'custom-japan', type: CollectionType.custom, name: '日本風景', postcards: [_sent3, _received1]),
];

class MockDataStore {
  Map<String, Postcard>? _cards;
  Map<String, Postcard> get cards => _cards ??= {for (final card in allCards) card.id: card};
  Directory? _imageDirectory;
  Directory get imageDirectory => _imageDirectory ??= Directory.systemTemp.createTempSync('postkeeper_mock_');
  void dispose() {
    if (_imageDirectory?.existsSync() == true) _imageDirectory!.deleteSync(recursive: true);
  }
  final Map<String, Person> people = {for (final person in [_me, _friend1, _friend2, _friend3]) person.id: person};
  final Map<String, Location> locations = {for (final location in [_home, _kaohsiung, _taipei, _tokyo, _lisbon, _kyoto, _porto, _vancouver]) location.id: location};
  int nextPersonId = 0;
  final Map<String, bool> favorites = {};

  Location saveLocation(Location location) {
    final existing = locations[location.id];
    if (existing != null) return existing;
    if (location.googlePlaceId != null) {
      for (final item in locations.values) {
        if (item.googlePlaceId == location.googlePlaceId) return item;
      }
    }
    locations[location.id] = location;
    return location;
  }

  Postcard resolve(Postcard card) => Postcard(
    id: card.id, orientation: card.orientation, createdAt: card.createdAt,
    updatedAt: card.updatedAt, frontImagePath: card.frontImagePath,
    backImagePath: card.backImagePath,
    sender: people[card.sender.id] ?? card.sender,
    recipient: people[card.recipient.id] ?? card.recipient,
    sendFrom: locations[card.sendFrom.id] ?? card.sendFrom,
    sendTo: locations[card.sendTo.id] ?? card.sendTo,
    isFavorite: favorites[card.id] ?? card.isFavorite, title: card.title, sentAt: card.sentAt,
    receivedAt: card.receivedAt, notes: card.notes,
  );
}

class MockPersonRepository implements PersonRepository {
  MockPersonRepository({MockDataStore? store}) : store = store ?? MockDataStore();
  final MockDataStore store;

  @override
  Future<Person> createPerson(String name) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty) throw ArgumentError.value(name, 'name');
    final person = Person(id: 'mock-new-${store.nextPersonId++}', name: trimmed, locations: const []);
    store.people[person.id] = person;
    return person;
  }

  @override
  Future<DeletePersonResult> deletePerson(String id) async {
    if (id == myId) return DeletePersonResult.protected;
    if (!store.people.containsKey(id)) return DeletePersonResult.notFound;
    if (store.cards.values.any((card) => card.sender.id == id || card.recipient.id == id)) return DeletePersonResult.referenced;
    store.people.remove(id);
    return DeletePersonResult.deleted;
  }

  @override
  Future<void> removeLocation(String id, String locationId) async {
    final person = store.people[id];
    if (person == null) throw StateError('Unknown person: $id');
    store.people[id] = Person(id: id, name: person.name, locations: person.locations.where((item) => item.id != locationId).toList());
  }

  @override
  Future<void> updateName(String id, String name) async {
    if (name.trim().isEmpty) throw ArgumentError.value(name, 'name');
    final person = store.people[id];
    if (person == null) throw StateError('Unknown person: $id');
    store.people[id] = Person(id: id, name: name.trim(), locations: person.locations);
  }

  @override
  Future<void> addLocation(String id, Location location) async {
    final person = store.people[id];
    if (person == null) throw StateError('Unknown person: $id');
    final saved = store.saveLocation(location);
    store.people[id] = Person(id: id, name: person.name, locations: [
      ...person.locations,
      if (!person.locations.any((item) => item.id == saved.id)) saved,
    ]);
  }

  @override
  Future<List<Person>> getAllUsers() async => List.of(store.people.values);
  @override
  Future<Person> getMyInfo() async => store.people[myId]!;
  @override
  Future<Person?> getPersonById(String id) async => store.people[id];
}

class MockLocationRepository implements LocationRepository {
  MockLocationRepository({MockDataStore? store}) : store = store ?? MockDataStore();
  final MockDataStore store;

  @override
  Future<List<Location>> getAllLocations() async => store.locations.values.toList()..sort((a, b) => a.id.compareTo(b.id));
  @override
  Future<Location?> getLocationById(String id) async => store.locations[id];
  @override
  Future<List<Location>> getLocationsByGooglePlaceId(String googlePlaceId) async =>
      store.locations.values.where((location) => location.googlePlaceId == googlePlaceId).toList();
  @override
  Future<LocationDeletionResult> deleteLocation(String id) async {
    if (!store.locations.containsKey(id)) return const LocationDeletionResult(notFound: true);
    final postcard = store.cards.values.any((card) => card.sendFrom.id == id || card.sendTo.id == id);
    final contact = store.people.values.any((person) => person.locations.any((location) => location.id == id));
    if (postcard || contact) return LocationDeletionResult(postcard: postcard, contact: contact);
    store.locations.remove(id);
    return const LocationDeletionResult();
  }
}

class MockPostcardRepository implements PostcardRepository {
  MockPostcardRepository({MockDataStore? store}) : store = store ?? MockDataStore();
  final MockDataStore store;
  List<Postcard> get _cards => store.cards.values.map(store.resolve).toList()..sort((a, b) {
    if (a.sentAt == null && b.sentAt == null) return 0;
    if (a.sentAt == null) return -1;
    if (b.sentAt == null) return 1;
    return a.sentAt!.compareTo(b.sentAt!);
  });
  Collection _resolveCollection(Collection collection) => Collection(
    id: collection.id, type: collection.type, name: collection.name,
    postcards: collection.postcards.map((card) => store.resolve(store.cards[card.id] ?? card)).toList(),
  );

  @override
  Future<Postcard> savePostcard(PostcardDraft draft) async {
    final id = draft.id ?? postcardId();
    final old = store.cards[id];
    if (draft.id != null && old == null) throw StateError('Postcard not found: $id');
    final root = store.imageDirectory.path;
    final images = PostcardImageService(root);
    final created = <String>[];
    String? front;
    String? back;
    var committed = false;
    try {
      if (draft.frontImage != null) { front = await images.write(id, draft.frontImage!); created.add(front); }
      if (draft.backImage != null) { back = await images.write(id, draft.backImage!); created.add(back); }
      final now = DateTime.now().toUtc();
      Person resolvePerson(Person? existing, String name) {
        if (existing != null && existing.id != dummyPersonId) {
          final found = store.people[existing.id];
          if (found == null) throw StateError('Unknown person: ${existing.id}');
          return found;
        }
        if (name.trim().isEmpty) return dummyPerson;
        return Person(id: postcardId(), name: name.trim(), locations: const []);
      }
      final sender = resolvePerson(draft.sender, draft.senderName);
      final recipient = resolvePerson(draft.recipient, draft.recipientName);
      final from = draft.sendFrom == null || draft.sendFrom!.id == dummyLocationId ? dummyLocation : store.saveLocation(draft.sendFrom!);
      final to = draft.sendTo == null || draft.sendTo!.id == dummyLocationId ? dummyLocation : store.saveLocation(draft.sendTo!);
      void savePerson(Person person, Location location, bool addLocation) {
        if (person.id == dummyPersonId) return;
        final current = store.people[person.id] ?? person;
        final locations = current.locations;
        store.people[person.id] = Person(id: current.id, name: current.name, locations: [
          ...locations,
          if (addLocation && location.id != dummyLocationId && !locations.any((item) => item.id == location.id)) location,
        ]);
      }
      savePerson(sender, from, draft.addSenderLocation);
      savePerson(recipient, to, draft.addRecipientLocation);
      final card = Postcard(
        id: id, orientation: draft.orientation, createdAt: old?.createdAt ?? now, updatedAt: now,
        frontImagePath: front != null ? p.joinAll([root, ...front.split('/')]) : draft.removeFrontImage ? '' : old?.frontImagePath ?? '',
        backImagePath: back != null ? p.joinAll([root, ...back.split('/')]) : draft.removeBackImage ? '' : old?.backImagePath ?? '',
        sender: sender, recipient: recipient,
        sendFrom: from, sendTo: to,
        sentAt: draft.sentAt, receivedAt: draft.receivedAt,
        isFavorite: store.favorites[id] ?? old?.isFavorite ?? false,
        title: draft.title.trim().isEmpty ? null : draft.title.trim(), notes: draft.notes,
      );
      store.cards[id] = card;
      committed = true;
      for (final path in [if (front != null || draft.removeFrontImage) old?.frontImagePath, if (back != null || draft.removeBackImage) old?.backImagePath]) {
        if (path != null && p.isWithin(root, path)) {
          final stillUsed = store.cards.values.any((item) => item.frontImagePath == path || item.backImagePath == path);
          if (!stillUsed) { try { await images.delete(p.relative(path, from: root).split(p.separator).join('/')); } catch (_) {} }
        }
      }
      return store.resolve(card);
    } catch (_) {
      if (!committed) { for (final path in created) { try { await images.delete(path); } catch (_) {} } }
      rethrow;
    }
  }

  @override
  Future<void> setFavorite(String id, bool isFavorite) async {
    if (!store.cards.values.any((card) => card.id == id)) throw StateError('Postcard not found: $id');
    store.favorites[id] = isFavorite;
  }

  @override
  Future<Postcard?> getPostcardById(String id) async {
    for (final card in _cards) {
      if (card.id == id) return card;
    }
    return null;
  }

  @override
  Future<Collection?> getCustomCollectionById(String id) async {
    for (final collection in mockCustomCollections) {
      if (collection.id == id) return _resolveCollection(collection);
    }
    return null;
  }

  @override
  Future<List<Postcard>> searchPostcards(String query) async {
    final term = query.trim().toLowerCase();
    return _cards.where((card) => [
      card.title, card.notes, card.sender.name, card.recipient.name,
      card.sendFrom.name, card.sendFrom.address, card.sendTo.name, card.sendTo.address,
    ].any((value) => value?.toLowerCase().contains(term) ?? false)).toList();
  }

  @override
  Future<List<Collection>> getCollectionsByRegion() async {
    final groups = groupCardsBy(_cards, (card) => CountryCode.getRegion(card.sendFrom.countryCode));
    final keys = groups.keys.toList()..sort();
    return [for (final key in keys) Collection(id: key, type: CollectionType.region, name: key, postcards: groups[key]!)];
  }

  @override
  Future<List<Collection>> getCollectionsByYear() async {
    final groups = groupCardsBy(_cards, (card) => card.sentAt?.year.toString() ?? '000');
    final keys = groups.keys.toList()..sort((a, b) => b.compareTo(a));
    return [for (final key in keys) Collection(id: key, type: CollectionType.year, name: key, postcards: groups[key]!)];
  }

  @override
  Future<List<Collection>> getCustomCollections() async => mockCustomCollections.map(_resolveCollection).toList();

  @override
  Future<Collection> getAllPostcards() async {
    return Collection(id: allCollectionId, type: CollectionType.system, name: "All", postcards: _cards);
  }

  @override
  Future<Postcard?> getLatestSent() async {
    final cards = _cards.where((card) => card.sender.id == myId && card.sentAt != null).toList()..sort((a, b) => b.sentAt!.compareTo(a.sentAt!));
    return cards.firstOrNull;
  }

  @override
  Future<Postcard?> getLatestReceived() async {
    final cards = _cards.where((card) => card.recipient.id == myId && card.receivedAt != null).toList()..sort((a, b) => b.receivedAt!.compareTo(a.receivedAt!));
    return cards.firstOrNull;
  }

  @override
  Future<Collection> getAllMySent() async {
    final filtered = _cards
      .where((card) => card.sender.id == _me.id)
      .toList();
    return Collection(id: sentCollectionId, type: CollectionType.system, name: 'My Sent', postcards: filtered);
  }

  @override
  Future<Collection> getAllMyReceived() async {
    final filtered = _cards
      .where((card) => card.recipient.id == _me.id)
      .toList();
    return Collection(id: receiveCollectionId, type: CollectionType.system, name: 'My Received', postcards: filtered);
  }

  @override
  Future<Collection> getAllFavorite() async {
    final filtered = _cards
      .where((card) => card.isFavorite)
      .toList();
    return Collection(id: favoriteCollectionId, type: CollectionType.system, name: 'Favorite', postcards: filtered);
  }
}
