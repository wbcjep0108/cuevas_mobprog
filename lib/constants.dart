import 'package:flutter/material.dart';

const Color fbPrimary = Color(0xFF0167f8);
const Color fbSecondary = Color(0xFF003bb3);
const Color fbDarkPrimary = Color(0xFF021452);
const Color fbLightPrimary = Color(0xFF74b7fb);
const Color fbTextColorWhite = Color(0xFFe0f0fd);

const String appName = 'Kwentuhan';

// Configurable profile details
const String profileName = 'Wilhem Bruce Cuevas';
const int profileFollowers = 1240;
const int profileFollowing = 385;

// Reusable image widget that supports both network URLs and local asset paths.
// Shows a loading indicator for network images and a fallback icon on error or empty path.
class AppImage extends StatelessWidget {
  const AppImage({
    super.key,
    required this.path,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.fallbackIcon = Icons.image_not_supported,
  });

  final String? path;
  final double? width;
  final double? height;
  final BoxFit fit;
  final IconData fallbackIcon;

  Widget _buildFallback() {
    return Container(
      width: width,
      height: height,
      color: fbLightPrimary.withValues(alpha: 0.25),
      alignment: Alignment.center,
      child: Icon(fallbackIcon, color: fbDarkPrimary),
    );
  }

  @override
  Widget build(BuildContext context) {
    final value = path?.trim();
    if (value == null || value.isEmpty) {
      return _buildFallback();
    }

    if (value.startsWith('http')) {
      return Image.network(
        value,
        width: width,
        height: height,
        fit: fit,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Container(
            width: width,
            height: height,
            color: fbLightPrimary.withValues(alpha: 0.15),
            alignment: Alignment.center,
            child: const SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          );
        },
        errorBuilder: (context, error, stackTrace) => _buildFallback(),
      );
    }

    return Image.asset(
      value,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (context, error, stackTrace) => _buildFallback(),
    );
  }
}
