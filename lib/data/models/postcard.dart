import 'dart:io';

import 'package:flutter/painting.dart';
import 'package:postkeeper/data/constants.dart';
import 'package:postkeeper/enums.dart';

import './location.dart';
import './person.dart';

class Postcard {
  Postcard({
    required this.id,
    required this.orientation,
    required this.createdAt,
    required this.updatedAt,
    required this.frontImagePath,
    required this.backImagePath,
    required this.sender,
    required this.recipient,
    required this.sendFrom,
    required this.sendTo,
    required this.isFavorite,
    this.title,
    this.sentAt,
    this.receivedAt,
    this.notes = '',
  });

  final String id;
  final String frontImagePath;
  final String backImagePath;
  final PostcardOrientation orientation;

  final String? title;

  final Person sender;
  final Person recipient;

  final Location sendFrom;
  final Location sendTo;

  final DateTime? sentAt;
  final DateTime? receivedAt;
  final DateTime createdAt;
  final DateTime updatedAt;

  final String notes;
  final bool isFavorite;

  static AssetImage getDefaultFrontImageSource(PostcardOrientation orientation) =>
      AssetImage(orientation == PostcardOrientation.landscape
          ? dummyCardLandscapeFront
          : dummyCardPortraitFront);

  static AssetImage getDefaultBackImageSource(PostcardOrientation orientation) =>
      AssetImage(orientation == PostcardOrientation.landscape
          ? dummyCardLandscapeBack
          : dummyCardPortraitBack);

  /// Empty paths represent sides without a user image.
  ImageProvider getFrontImageSource() {
    if (frontImagePath.isNotEmpty) {
      return frontImagePath.startsWith('assets/')
          ? AssetImage(frontImagePath)
          : FileImage(File(frontImagePath));
    }
    return getDefaultFrontImageSource(orientation);
  }

  ImageProvider getBackImageSource() {
    if (backImagePath.isNotEmpty) {
      return backImagePath.startsWith('assets/')
          ? AssetImage(backImagePath)
          : FileImage(File(backImagePath));
    }
    return getDefaultBackImageSource(orientation);
  }
}
