// Repository interface for Product catalog.
// Implementations should handle data retrieval/storage from a remote API or local cache.
// Methods return Either<Failure, T> where Failure is from the core domain.
//
// Add/resolve these imports in your project (the lines are provided as stubs):
// import 'package:dartz/dartz.dart';
// import 'package:your_project/src/core/failure.dart';

/// Interface for product repository operations.
abstract class IProductRepository {
  /// Get a paged or full list of products.
  ///
  /// Parameters:
  /// - [page]: optional page number for pagination
  /// - [pageSize]: optional page size
  ///
  /// Returns: Future<Either<Failure, List<Product>>>
  Future /* Either<Failure, List<Product>> */ getProductList(
      {int? page, int? pageSize});

  /// Get full product details for a specific product id.
  ///
  /// Returns: Future<Either<Failure, Product>>
  Future /* Either<Failure, Product> */ getProductDetails(
      {required String productId});

  /// Search products by query and optional filters like brand, petType, category, size.
  ///
  /// Returns: Future<Either<Failure, List<Product>>>
  Future /* Either<Failure, List<Product>> */ searchProducts(
      {required String query, Map<String, dynamic>? filters});
}
