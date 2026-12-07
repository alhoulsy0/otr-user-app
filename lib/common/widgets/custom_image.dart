import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:sixam_mart/util/app_constants.dart';
import 'package:sixam_mart/util/images.dart';

class CustomImage extends StatelessWidget {
  final String image;
  final double? height;
  final double? width;
  final BoxFit? fit;
  final bool isNotification;
  final String placeholder;
  final bool isHovered;
  final Color? color;
  final int? cacheWidth;
  final int? cacheHeight;
  final String? blurHash;

  const CustomImage({
    super.key,
    required this.image,
    this.height,
    this.width,
    this.fit = BoxFit.cover,
    this.isNotification = false,
    this.placeholder = '',
    this.isHovered = false,
    this.color,
    this.cacheWidth,
    this.cacheHeight,
    this.blurHash,
  });

  @override
  Widget build(BuildContext context) {
    final double dpr = MediaQuery.devicePixelRatioOf(context).clamp(1.0, 3.0);
    final int? effectiveCacheWidth = cacheWidth ??
        (width != null && width!.isFinite && width! > 0
            ? (width! * dpr).round().clamp(120, 900)
            : null);
    final int? effectiveCacheHeight = cacheHeight ??
        (height != null && height!.isFinite && height! > 0
            ? (height! * dpr).round().clamp(120, 900)
            : null);

    final Widget imageWidget = CachedNetworkImage(
      color: color,
      imageUrl: kIsWeb ? '${AppConstants.baseUrl}/image-proxy?url=$image' : image,
      height: height,
      width: width,
      fit: fit,
      memCacheWidth: effectiveCacheWidth,
      memCacheHeight: effectiveCacheHeight,
      fadeInDuration: const Duration(milliseconds: 120),
      fadeOutDuration: const Duration(milliseconds: 80),
      placeholder: (context, url) => SizedBox(
        height: height,
        width: width,
        child: const ColoredBox(color: Color(0xFFF3F4F6)),
      ),
      errorWidget: (context, url, error) => SizedBox(
        height: height,
        width: width,
        child: ColoredBox(
          color: const Color(0xFFF3F4F6),
          child: Center(
            child: Opacity(
              opacity: 0.35,
              child: Image.asset(
                placeholder.isNotEmpty
                    ? placeholder
                    : (isNotification
                        ? Images.notificationPlaceholder
                        : Images.placeholder),
                height: (height != null && height!.isFinite) ? height! * 0.45 : 32,
                width: (width != null && width!.isFinite) ? width! * 0.45 : 32,
                fit: BoxFit.contain,
                color: color,
              ),
            ),
          ),
        ),
      ),
    );

    if (!kIsWeb && !isHovered) {
      return imageWidget;
    }

    return AnimatedScale(
      scale: isHovered ? 1.05 : 1.0,
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeInOut,
      child: imageWidget,
    );
  }
}
