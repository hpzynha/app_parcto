import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class ParctoCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;

  const ParctoCard({super.key, required this.child, this.padding});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding ?? const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border, width: 0.5),
      ),
      child: child,
    );
  }
}
