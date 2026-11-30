import 'package:flutter_test/flutter_test.dart';
import 'package:postkeeper/data/repositories/mock.dart';
import 'package:postkeeper/domain/models/location.dart';

void main() {
  test('共用地點資料且依明信片及聯絡人引用限制刪除', () async {
    final store = MockDataStore();
    final people = MockPersonRepository(store: store);
    final postcards = MockPostcardRepository(store: store);
    final locations = MockLocationRepository(store: store);
    final person = await people.createPerson('Alice');
    const place = Location(id: 'new', name: 'New', countryCode: 'TW', googlePlaceId: 'place');
    await people.addLocation(person.id, place);
    expect((await locations.getLocationById('new'))?.id, 'new');
    expect(await locations.getLocationsByGooglePlaceId('place'), hasLength(1));
    await people.addLocation(person.id, const Location(id: 'duplicate', name: 'Duplicate', countryCode: 'TW', googlePlaceId: 'place'));
    expect((await people.getPersonById(person.id))!.locations, hasLength(1));
    expect((await locations.deleteLocation('new')).contact, isTrue);
    await people.removeLocation(person.id, 'new');
    expect((await locations.deleteLocation('new')).deleted, isTrue);
    expect((await locations.deleteLocation('new')).notFound, isTrue);
    final card = (await postcards.getAllPostcards()).postcards.firstWhere((card) => card.sendFrom.id != card.sendTo.id);
    final result = await locations.deleteLocation(card.sendFrom.id);
    expect(result.postcard, isTrue);
    expect(await locations.getLocationById(card.sendFrom.id), isNotNull);
  });

  test('修改聯絡人後明信片與收藏夾讀取相同的新資料', () async {
    final store = MockDataStore();
    final people = MockPersonRepository(store: store);
    final postcards = MockPostcardRepository(store: store);
    final cards = (await postcards.getAllPostcards()).postcards;
    final card = cards.firstWhere((card) => card.sender.id != 'me-id' && card.sender.id.isNotEmpty);
    await people.updateName(card.sender.id, 'Updated');
    expect((await postcards.getPostcardById(card.id))!.sender.name, 'Updated');
    expect((await postcards.searchPostcards('Updated')).any((item) => item.id == card.id), isTrue);
    final collections = await postcards.getCustomCollections();
    expect(collections.expand((collection) => collection.postcards).where((item) => item.sender.id == card.sender.id).every((item) => item.sender.name == 'Updated'), isTrue);
  });
}
