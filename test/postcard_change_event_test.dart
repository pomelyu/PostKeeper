import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:postkeeper/data/models/collection.dart';
import 'package:postkeeper/data/models/location.dart';
import 'package:postkeeper/data/models/person.dart';
import 'package:postkeeper/data/models/postcard.dart';
import 'package:postkeeper/data/models/postcard_change_event.dart';
import 'package:postkeeper/data/repositories/mock.dart';
import 'package:postkeeper/ui/keeper_view.dart';
import 'package:postkeeper/ui/map_view/map_view.dart';

class TrackingRepository extends MockPostcardRepository {
  int regions = 0;
  int years = 0;
  int favorites = 0;
  int all = 0;

  @override
  Future<List<Collection>> getCollectionsByRegion() {
    regions++;
    return super.getCollectionsByRegion();
  }

  @override
  Future<List<Collection>> getCollectionsByYear() {
    years++;
    return super.getCollectionsByYear();
  }

  @override
  Future<Collection> getAllFavorite() {
    favorites++;
    return super.getAllFavorite();
  }

  @override
  Future<Collection> getAllPostcards() {
    all++;
    return super.getAllPostcards();
  }
}

void main() {
  test('寄收任一方的人物、地點與日期變更會合併為單一事件', () async {
    final original =
        (await MockPostcardRepository().getAllPostcards()).postcards.first;
    final changed = Postcard(
      id: original.id,
      orientation: original.orientation,
      createdAt: original.createdAt,
      updatedAt: original.updatedAt,
      frontImagePath: original.frontImagePath,
      backImagePath: original.backImagePath,
      sender: original.sender,
      recipient: const Person(id: 'new-person', name: '', locations: []),
      sendFrom: original.sendFrom,
      sendTo: const Location(id: 'new-location', name: '', countryCode: ''),
      sentAt: original.sentAt,
      receivedAt: DateTime(2030),
      isFavorite: original.isFavorite,
      title: original.title,
      notes: original.notes,
    );
    final event = PostcardChangeEvent.fromSaved(original, changed)!;
    expect(event.postcardId, original.id);
    expect(event.changes, {
      PostcardChange.person,
      PostcardChange.location,
      PostcardChange.date,
    });
    expect(PostcardChangeEvent.fromSaved(original, original), isNull);
    expect(PostcardChangeEvent.fromSaved(null, changed)!.changes, {
      PostcardChange.created,
    });
  });

  testWidgets('最愛更新只重查收藏且不刷新地圖，地點日期更新對應分組', (tester) async {
    final events = ValueNotifier<PostcardChangeEvent?>(null);
    final repo = TrackingRepository();
    final keeper = KeeperViewModel(repository: repo, postcardChanges: events);
    final map = MapViewModel(repository: repo, postcardChanges: events);
    await keeper.initialize();
    await map.initialize();
    final initialRegions = repo.regions;
    final initialYears = repo.years;
    final initialFavorites = repo.favorites;
    final initialAll = repo.all;
    final camera = map.cameraRequest;
    events.value = PostcardChangeEvent(
      postcardId: 'a',
      changes: {PostcardChange.favorite},
    );
    await tester.pump();
    await tester.pump();
    expect(repo.favorites, initialFavorites + 1);
    expect(repo.regions, initialRegions);
    expect(repo.years, initialYears);
    expect(repo.all, initialAll);
    expect(map.cameraRequest, camera);
    events.value = PostcardChangeEvent(
      postcardId: 'a',
      changes: {PostcardChange.location, PostcardChange.date},
    );
    await tester.pump();
    await tester.pump();
    expect(repo.regions, initialRegions + 1);
    expect(repo.years, initialYears + 1);
    expect(repo.all, initialAll + 1);
    expect(map.cameraRequest, camera + 1);
    keeper.dispose();
    map.dispose();
    events.dispose();
  });
}
