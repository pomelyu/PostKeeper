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

  test('明信片有圖片路徑時回傳其圖片來源', () async {
    final original =
        (await MockPostcardRepository().getAllPostcards()).postcards.first;
    final card = Postcard(
      id: original.id,
      orientation: original.orientation,
      createdAt: original.createdAt,
      updatedAt: original.updatedAt,
      frontImagePath: 'assets/front.jpg',
      backImagePath: 'assets/back.jpg',
      sender: original.sender,
      recipient: original.recipient,
      sendFrom: original.sendFrom,
      sendTo: original.sendTo,
      isFavorite: original.isFavorite,
    );
    expect(
      (card.getFrontImageSource() as AssetImage).assetName,
      'assets/front.jpg',
    );
    expect(
      (card.getBackImageSource() as AssetImage).assetName,
      'assets/back.jpg',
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
