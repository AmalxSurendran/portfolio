import '../entities/portfolio.dart';
import '../repositories/portfolio_repository.dart';

class GetPortfolio {
  final PortfolioRepository _repository;
  const GetPortfolio(this._repository);

  Portfolio call() => _repository.getPortfolio();
}
