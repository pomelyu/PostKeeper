import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:postkeeper/data/constants.dart';
import 'package:postkeeper/data/models/postcard.dart';
import 'package:postkeeper/data/repositories/mock.dart';
import 'package:postkeeper/enums.dart';

void main() {
  test('依明信片方向與正反面選擇預設圖片來源', () {
    expect(
      Postcard.getDefaultFrontImageSource(PostcardOrientation.landscape)
          .assetName,
      dummyCardLandscapeFront,
    );
    expect(
      Postcard.getDefaultBackImageSource(PostcardOrientation.landscape)
          .assetName,
      dummyCardLandscapeBack,
    );
    expect(
      Postcard.getDefaultFrontImageSource(PostcardOrientation.portrait)
          .assetName,
      dummyCardPortraitFront,
    );
    expect(
      Postcard.getDefaultBackImageSource(PostcardOrientation.portrait)
          .assetName,
      dummyCardPortraitBack,
    );
  });

  test('舊 mock 圖片路徑仍使用 asset 來源', () async {
    final original = (await MockPostcardRepository().getAllPostcards()).postcards.first;
    final card = Postcard(
      id: original.id, orientation: original.orientation,
      createdAt: original.createdAt, updatedAt: original.updatedAt,
      frontImagePath: 'assets/postcard/landscape_front.jp2', backImagePath: '',
      sender: original.sender, recipient: original.recipient,
      sendFrom: original.sendFrom, sendTo: original.sendTo, isFavorite: false,
    );
    expect(card.getFrontImageSource(), isA<AssetImage>());
  });

  test('明信片有圖片路徑時回傳其圖片來源', () async {
    final original =
        (await MockPostcardRepository().getAllPostcards()).postcards.first;
    final card = Postcard(
      id: original.id,
      orientation: original.orientation,
      createdAt: original.createdAt,
      updatedAt: original.updatedAt,
      frontImagePath: '/images/front.jpg',
      backImagePath: '/images/back.jpg',
      sender: original.sender,
      recipient: original.recipient,
      sendFrom: original.sendFrom,
      sendTo: original.sendTo,
      isFavorite: original.isFavorite,
    );
    expect(
      (card.getFrontImageSource() as FileImage).file.path,
      '/images/front.jpg',
    );
    expect(
      (card.getBackImageSource() as FileImage).file.path,
      '/images/back.jpg',
    );
    expect(
      original.getFrontImageSource(),
      Postcard.getDefaultFrontImageSource(original.orientation),
    );
    expect(
      original.getBackImageSource(),
      Postcard.getDefaultBackImageSource(original.orientation),
    );
  });
}
