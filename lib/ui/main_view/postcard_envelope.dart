import 'package:flutter/material.dart';
import 'package:postkeeper/data/models/postcard.dart';
import 'package:postkeeper/ui/core/illustration.dart';
import 'package:postkeeper/ui/core/postcard_frame.dart';

/// Reference artwork coordinates are kept in a fixed canvas and scaled together.
/// The photo sits behind the envelope front and the tiger's paws.
class PostcardEnvelope extends StatelessWidget {
  const PostcardEnvelope({super.key, required this.postcard});
  final Postcard? postcard;

  @override
  Widget build(BuildContext context) {
    const double width = 378;
    const double height = 335;
    const double verticalInset = 12;

    return FittedBox(
      fit: BoxFit.contain,
      child: SizedBox(
        width: width,
        height: height,
        child: Stack(
          children: [
            Positioned.fill(
              child: ClipPath(
                key: const ValueKey('postcard-opening-clip'),
                clipper: _PostcardOpeningClipper(
                  width: width,
                  height: height,
                  verticalInset: verticalInset,
                ),
                child: Stack(
                  children: [
                    Positioned(
                      left: 45,
                      top: 63,
                      child: Transform.rotate(
                        angle: 0.18,
                        alignment: Alignment.topLeft,
                        child: Container(
                          width: 340,
                          height: 215,
                          padding: const EdgeInsets.all(10),
                          child: PostcardFrame(postcard: postcard, fit: BoxFit.cover),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const Positioned.fill(
              child: IgnorePointer(
                child: Illustration('home-front', width: width, height: height),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The opening uses proportions of the artwork inside the canvas.
class _PostcardOpeningClipper extends CustomClipper<Path> {
  _PostcardOpeningClipper({
    required this.width,
    required this.height,
    required this.verticalInset,
  }) : assert(width > 0),
       assert(height > verticalInset * 2),
       assert(verticalInset >= 0);

  final double width;
  final double height;
  final double verticalInset;

  @override
  Path getClip(Size size) {
    final artworkHeight = height - verticalInset * 2;
    Offset point(double x, double y) =>
        Offset(width * x, verticalInset + artworkHeight * y);
    final topLeft = point(0.170635, 0.221498);
    final topRight = point(0.912698, 0.390879);
    final right = point(0.875661, 0.644951);
    final bottom = point(0.497354, 0.918567);
    final left = point(0.107143, 0.644951);
    return Path()
      ..moveTo(topLeft.dx, topLeft.dy)
      ..lineTo(topRight.dx, topRight.dy)
      ..lineTo(right.dx, right.dy)
      ..lineTo(bottom.dx, bottom.dy)
      ..lineTo(left.dx, left.dy)
      ..close();
  }

  @override
  bool shouldReclip(covariant _PostcardOpeningClipper oldClipper) =>
      width != oldClipper.width ||
      height != oldClipper.height ||
      verticalInset != oldClipper.verticalInset;
}
