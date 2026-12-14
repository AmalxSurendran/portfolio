import 'package:flutter/material.dart';

import '../../domain/entities/portfolio.dart';
import '../../../../shared/theme/app_colors.dart';

class Footer extends StatelessWidget {
  final Portfolio portfolio;
  const Footer({super.key, required this.portfolio});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: Text(
        '© ${DateTime.now().year} ${portfolio.name} · Built with Flutter',
        textAlign: TextAlign.center,
        style: const TextStyle(color: AppColors.muted, fontSize: 13),
      ),
    );
  }
}
