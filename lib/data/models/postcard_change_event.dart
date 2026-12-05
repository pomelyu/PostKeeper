import 'package:postkeeper/data/models/postcard.dart';

enum PostcardChange { created, favorite, content, person, location, date }

class PostcardChangeEvent {
  PostcardChangeEvent({
    required this.postcardId,
    required Set<PostcardChange> changes,
  }) : changes = Set.unmodifiable(changes);

  final String postcardId;
  final Set<PostcardChange> changes;

  bool containsAny(Set<PostcardChange> types) => changes.any(types.contains);

  static PostcardChangeEvent? fromSaved(Postcard? before, Postcard after) {
    if (before == null) {
      return PostcardChangeEvent(
        postcardId: after.id,
        changes: {PostcardChange.created},
      );
    }
    final changes = <PostcardChange>{
      if (before.title != after.title ||
          before.notes != after.notes ||
          before.orientation != after.orientation ||
          before.frontImagePath != after.frontImagePath ||
          before.backImagePath != after.backImagePath)
        PostcardChange.content,
      if (before.sender.id != after.sender.id ||
          before.recipient.id != after.recipient.id)
        PostcardChange.person,
      if (before.sendFrom.id != after.sendFrom.id ||
          before.sendTo.id != after.sendTo.id)
        PostcardChange.location,
      if (before.sentAt != after.sentAt ||
          before.receivedAt != after.receivedAt)
        PostcardChange.date,
      if (before.isFavorite != after.isFavorite) PostcardChange.favorite,
    };
    return changes.isEmpty
        ? null
        : PostcardChangeEvent(postcardId: after.id, changes: changes);
  }
}
