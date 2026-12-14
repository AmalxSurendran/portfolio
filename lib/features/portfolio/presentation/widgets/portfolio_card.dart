import 'package:flutter/material.dart';

import '../../../../shared/theme/app_colors.dart';

class PortfolioCard extends StatelessWidget {
  final Widget child;
  final bool highlighted;
  const PortfolioCard({
    super.key,
    required this.child,
    this.highlighted = false,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.bg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: highlighted ? AppColors.accent : AppColors.border,
        ),
      ),
      child: child,
    );
  }
}
