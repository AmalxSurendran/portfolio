import 'package:flutter/widgets.dart' show Size;
import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio_app/features/portfolio/data/datasources/portfolio_local_data_source.dart';
import 'package:portfolio_app/main.dart';
import 'package:visibility_detector/visibility_detector.dart';

void main() {
  VisibilityDetectorController.instance.updateInterval = Duration.zero;
  final portfolio = const PortfolioLocalDataSource().load();

  testWidgets('Portfolio renders hero and sections', (tester) async {
    tester.view.physicalSize = const Size(1400, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const PortfolioApp());
    await tester.pump(const Duration(seconds: 2));
    expect(find.text(portfolio.name), findsWidgets);
    expect(find.text('Education'), findsWidgets);
    expect(find.text('Projects'), findsWidgets);
  });

  testWidgets('Portfolio renders on a phone-sized screen', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const PortfolioApp());
    await tester.pump(const Duration(seconds: 2));
    expect(find.text(portfolio.tagline), findsOneWidget);
  });
}
