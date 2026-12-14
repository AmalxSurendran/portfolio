import '../../domain/entities/portfolio.dart';
import '../../domain/repositories/portfolio_repository.dart';
import '../datasources/portfolio_local_data_source.dart';

class PortfolioRepositoryImpl implements PortfolioRepository {
  final PortfolioLocalDataSource _local;
  const PortfolioRepositoryImpl(this._local);

  @override
  Portfolio getPortfolio() => _local.load();
}
