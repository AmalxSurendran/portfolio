import 'package:flutter/material.dart';

import '../../../../shared/theme/app_colors.dart';

class SkillTag extends StatelessWidget {
  final String label;
  const SkillTag(this.label, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.accent.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: const TextStyle(color: AppColors.accent, fontSize: 13),
      ),
    );
  }
}
