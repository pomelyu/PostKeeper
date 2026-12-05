import 'dart:typed_data';

import 'package:postkeeper/data/models/location.dart';
import 'package:postkeeper/data/models/person.dart';
import 'package:postkeeper/enums.dart';

class PostcardDraft {
  const PostcardDraft({
    this.id,
    required this.orientation,
    required this.title,
    required this.notes,
    this.sender,
    this.recipient,
    this.senderName = '',
    this.recipientName = '',
    this.addSenderLocation = false,
    this.addRecipientLocation = false,
    this.sendFrom,
    this.sendTo,
    this.sentAt,
    this.receivedAt,
    this.frontImage,
    this.backImage,
    this.removeFrontImage = false,
    this.removeBackImage = false,
  });

  final String? id;
  final PostcardOrientation orientation;
  final String title;
  final String notes;
  final Person? sender;
  final Person? recipient;
  final String senderName;
  final String recipientName;
  final bool addSenderLocation;
  final bool addRecipientLocation;
  final Location? sendFrom;
  final Location? sendTo;
  final DateTime? sentAt;
  final DateTime? receivedAt;
  final Uint8List? frontImage;
  final Uint8List? backImage;
  final bool removeFrontImage;
  final bool removeBackImage;
}
