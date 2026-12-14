import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio_app/features/portfolio/presentation/widgets/portfolio_card.dart';
import 'package:portfolio_app/main.dart';
import 'package:portfolio_app/shared/widgets/equal_height_grid.dart';
import 'package:visibility_detector/visibility_detector.dart';

void main() {
  VisibilityDetectorController.instance.updateInterval = Duration.zero;

  for (final width in [1400.0, 700.0, 390.0]) {
    testWidgets('cards in each grid share one size at width $width', (
      tester,
    ) async {
      tester.view.physicalSize = Size(width, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(const PortfolioApp());
      await tester.pump(const Duration(seconds: 2));

      final grids = find.byType(EqualHeightGrid, skipOffstage: false);
      expect(grids, findsNWidgets(3)); // Skills, Education and Projects

      for (final grid in grids.evaluate()) {
        final cards = find.descendant(
          of: find.byWidget(grid.widget),
          matching: find.byType(PortfolioCard),
          skipOffstage: false,
        );
        final sizes = cards
            .evaluate()
            .map((e) => tester.getSize(find.byWidget(e.widget)))
            .toSet();
        expect(cards, findsAtLeastNWidgets(2));
        expect(sizes, hasLength(1), reason: 'card sizes differ: $sizes');
      }
    });
  }
}
