
import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class RecipeImage extends StatelessWidget {
  final String imageUrl;
  final double height;
  final double width;
  final BorderRadius borderRadius;

  const RecipeImage({
    super.key,
    required this.imageUrl,
    required this.height,
    required this.width,
    this.borderRadius = const BorderRadius.all(
      Radius.circular(18),
    ),
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius,
      child: SizedBox(
        width: width,
        height: height,
        child: Image.network(
          imageUrl,
          fit: BoxFit.cover,
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) {
              return child;
            }

            return Container(
              color: AppTheme.backgroundColor,
              child: const Center(
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppTheme.primaryColor,
                ),
              ),
            );
          },
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: AppTheme.backgroundColor,
              child: const Center(
                child: Icon(
                  Icons.restaurant_rounded,
                  size: 40,
                  color: AppTheme.primaryColor,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
