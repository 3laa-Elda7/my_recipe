import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class SectionHeading extends StatelessWidget {
  final String title;

  const SectionHeading({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        color: AppTheme.darkGreenColor,
        fontSize: 21,
        fontWeight: FontWeight.bold,
        letterSpacing: -0.4,
      ),
    );
  }
}
