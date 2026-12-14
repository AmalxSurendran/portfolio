import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../shared/widgets/animations.dart';

/// Lays out text and an illustration side by side, stacking on narrow screens.
class WithIllustration extends StatelessWidget {
  final Widget content;
  final String asset;
  final String label;
  final bool imageFirst;
  const WithIllustration({
    super.key,
    required this.content,
    required this.asset,
    required this.label,
    this.imageFirst = false,
  });

  @override
  Widget build(BuildContext context) {
    final narrow = MediaQuery.sizeOf(context).width < 800;
    final image = Reveal(
      delay: const Duration(milliseconds: 200),
      from: Offset(imageFirst ? -0.1 : 0.1, 0),
      child: Floating(
        distance: 8,
        period: const Duration(seconds: 5),
        child: SvgPicture.asset(
          asset,
          width: narrow ? 260 : 360,
          semanticsLabel: label,
        ),
      ),
    );
    final text = Reveal(child: content);
    if (narrow) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          text,
          const SizedBox(height: 32),
          Center(child: image),
        ],
      );
    }
    return Row(
      children: imageFirst
          ? [image, const SizedBox(width: 48), Expanded(child: text)]
          : [Expanded(child: text), const SizedBox(width: 48), image],
    );
  }
}
