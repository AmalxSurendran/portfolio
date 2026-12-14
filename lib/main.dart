import 'package:flutter/material.dart';

import 'features/portfolio/data/datasources/portfolio_local_data_source.dart';
import 'features/portfolio/data/repositories/portfolio_repository_impl.dart';
import 'features/portfolio/domain/usecases/get_portfolio.dart';
import 'features/portfolio/presentation/pages/portfolio_page.dart';
import 'shared/theme/app_theme.dart';

void main() {
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Amal Surendran — Portfolio',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      home: const PortfolioPage(
        getPortfolio: GetPortfolio(
          PortfolioRepositoryImpl(PortfolioLocalDataSource()),
        ),
      ),
    );
  }
}
