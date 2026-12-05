import 'package:flutter/material.dart';
import 'package:postkeeper/data/models/postcard.dart';
import 'package:postkeeper/enums.dart';
import 'package:postkeeper/ui/style.dart';

import 'postcard_preview.dart';

class PostcardImage extends StatelessWidget {
  const PostcardImage({
    super.key,
    required this.postcard,
    required this.showBack,
  });
  final Postcard postcard;
  final bool showBack;
  @override
  Widget build(BuildContext context) => Center(
    child: GestureDetector(
      key: const ValueKey('postcard-image-preview'),
      onTap: () => PostcardPreview.open(
        context,
        frontImageSource: postcard.getFrontImageSource(),
        backImageSource: postcard.getBackImageSource(),
        showBack: showBack,
        rotate: postcard.orientation == PostcardOrientation.landscape,
      ),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: backgroundColor,
          border: Border.all(color: borderColor),
          borderRadius: BorderRadius.circular(8),
          boxShadow: const [
            BoxShadow(
              color: Color(0x206B583C),
              blurRadius: 8,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Image(
          image: showBack ? postcard.getBackImageSource() : postcard.getFrontImageSource(),
          errorBuilder: (_, _, _) => const Icon(Icons.broken_image_outlined),
          key: ValueKey(
            showBack ? 'postcard-back-image' : 'postcard-front-image',
          ),
          height: postcard.orientation == PostcardOrientation.landscape
              ? 240
              : 300,
          fit: BoxFit.contain,
        ),
      ),
    ),
  );
}
