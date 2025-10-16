// UseCase: SearchProductsUseCase
// Responsible for searching products by query and optional filters.
// Returns Either<Failure, List<Product>>.
//
// import 'package:dartz/dartz.dart';
// import 'package:your_project/src/core/failure.dart';
import '../../product_catalog/repositories/i_product_repository.dart';

class SearchProductsUseCase {
  final IProductRepository repository;

  SearchProductsUseCase(this.repository);

  /// Execute the search with [query] and optional [filters].
  /// Filters can include brand, petType, category, size, etc.
  /// Returns Future<Either<Failure, List<Product>>>
  Future /* Either<Failure, List<Product>> */ call(
      {required String query, Map<String, dynamic>? filters}) {
    return repository.searchProducts(query: query, filters: filters);
  }
}
