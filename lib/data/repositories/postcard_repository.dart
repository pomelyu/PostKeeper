import 'package:postkeeper/data/models/collection.dart';
import 'package:postkeeper/data/models/postcard.dart';
import 'package:postkeeper/data/models/postcard_draft.dart';

abstract interface class PostcardRepository {
  Future<Postcard> savePostcard(PostcardDraft draft);
  Future<Collection> getAllPostcards();
  Future<List<Collection>> getCollectionsByRegion();
  Future<List<Collection>> getCollectionsByYear();
  Future<List<Collection>> getCustomCollections();

  Future<Postcard?> getLatestSent();
  Future<Postcard?> getLatestReceived();

  Future<Collection> getAllMySent();
  Future<Collection> getAllMyReceived();
  Future<Collection> getAllFavorite();

  Future<void> setFavorite(String id, bool isFavorite);

  Future<Postcard?> getPostcardById(String id);
  Future<Collection?> getCustomCollectionById(String id);
  Future<List<Postcard>> searchPostcards(String query);
}
