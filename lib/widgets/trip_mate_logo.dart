// lib/widgets/trip_mate_logo.dart

import 'package:flutter/material.dart';

class TripMateLogo extends StatelessWidget {
  // Define optional parameters for size control
  final double? width;
  final double? height;

  // The asset path must exactly match where you saved the file!
  // (Assuming you saved the logo as 'tripmate_full_logo.png' in 'assets/images/')
  static const String logoAssetPath = 'assets/images/tripmate_logo.png';

  const TripMateLogo({
    super.key,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    // You can set a default size for the logo that works well on most screens
    const double defaultWidth = 300;
    const double defaultHeight = 120;

    return Image.asset(
      logoAssetPath,
      width: width ?? defaultWidth,
      height: height ?? defaultHeight,
      fit: BoxFit.contain, // Ensures the entire image is displayed correctly
    );
  }
}