import 'package:flutter/material.dart';

import '../../../../shared/theme/app_colors.dart';
import '../../../../shared/theme/app_theme.dart';
import '../../domain/entities/portfolio.dart';
import '../../domain/usecases/get_portfolio.dart';
import '../widgets/about_section.dart';
import '../widgets/contact_section.dart';
import '../widgets/education_section.dart';
import '../widgets/experience_section.dart';
import '../widgets/footer.dart';
import '../widgets/hero_section.dart';
import '../widgets/projects_section.dart';
import '../widgets/skills_section.dart';

class PortfolioPage extends StatefulWidget {
  final GetPortfolio getPortfolio;
  const PortfolioPage({super.key, required this.getPortfolio});

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  final _sections = const [
    'About',
    'Skills',
    'Experience',
    'Education',
    'Projects',
    'Contact',
  ];
  late final _keys = {for (final s in _sections) s: GlobalKey()};
  late final Portfolio _portfolio = widget.getPortfolio();
  final _scroll = ScrollController();
  final _progress = ValueNotifier<double>(0);

  @override
  void initState() {
    super.initState();
    _scroll.addListener(() {
      final max = _scroll.position.maxScrollExtent;
      _progress.value = max <= 0 ? 0 : (_scroll.offset / max).clamp(0, 1);
    });
  }

  @override
  void dispose() {
    _scroll.dispose();
    _progress.dispose();
    super.dispose();
  }

  void _scrollTo(String section) {
    final ctx = _keys[section]?.currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(
        ctx,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= 800;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.bg.withValues(alpha: 0.9),
        surfaceTintColor: Colors.transparent,
        titleSpacing: 24,
        title: MouseRegion(
          cursor: SystemMouseCursors.click,
          child: GestureDetector(
            onTap: () => _scroll.animateTo(
              0,
              duration: const Duration(milliseconds: 700),
              curve: Curves.easeInOutCubic,
            ),
            child: const Text.rich(
              TextSpan(
                children: [
                  TextSpan(text: 'portfolio'),
                  TextSpan(
                    text: '.',
                    style: TextStyle(color: AppColors.accent),
                  ),
                ],
              ),
              style: TextStyle(
                fontFamily: AppTheme.fontFamily,
                fontSize: 24,
                fontWeight: FontWeight.w700,
                fontVariations: [FontVariation('wght', 700)],
                letterSpacing: -0.8,
                color: AppColors.text,
              ),
            ),
          ),
        ),
        actions: isWide
            ? [
                for (final s in _sections)
                  TextButton(
                    onPressed: () => _scrollTo(s),
                    child: Text(
                      s,
                      style: const TextStyle(color: AppColors.text),
                    ),
                  ),
                const SizedBox(width: 16),
              ]
            : null,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(3),
          child: ValueListenableBuilder(
            valueListenable: _progress,
            builder: (context, v, _) => Align(
              alignment: Alignment.centerLeft,
              child: FractionallySizedBox(
                widthFactor: v,
                child: Container(
                  height: 3,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [AppColors.accent, AppColors.indigo],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
      floatingActionButton: ValueListenableBuilder(
        valueListenable: _progress,
        builder: (context, v, _) => AnimatedScale(
          scale: v > 0.08 ? 1 : 0,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOutBack,
          child: FloatingActionButton.small(
            tooltip: 'Back to top',
            backgroundColor: AppColors.accent,
            foregroundColor: AppColors.bg,
            onPressed: () => _scroll.animateTo(
              0,
              duration: const Duration(milliseconds: 700),
              curve: Curves.easeInOutCubic,
            ),
            child: const Icon(Icons.arrow_upward_rounded),
          ),
        ),
      ),
      endDrawer: isWide
          ? null
          : Drawer(
              backgroundColor: AppColors.surface,
              child: SafeArea(
                child: ListView(
                  children: [
                    for (final s in _sections)
                      ListTile(
                        title: Text(s),
                        onTap: () {
                          Navigator.pop(context);
                          _scrollTo(s);
                        },
                      ),
                  ],
                ),
              ),
            ),
      body: SingleChildScrollView(
        controller: _scroll,
        child: Column(
          children: [
            HeroSection(
              portfolio: _portfolio,
              onContact: () => _scrollTo('Contact'),
              onWork: () => _scrollTo('Projects'),
            ),
            AboutSection(key: _keys['About'], portfolio: _portfolio),
            SkillsSection(key: _keys['Skills'], portfolio: _portfolio),
            ExperienceSection(key: _keys['Experience'], portfolio: _portfolio),
            EducationSection(key: _keys['Education'], portfolio: _portfolio),
            ProjectsSection(key: _keys['Projects'], portfolio: _portfolio),
            ContactSection(key: _keys['Contact'], portfolio: _portfolio),
            Footer(portfolio: _portfolio),
          ],
        ),
      ),
    );
  }
}
