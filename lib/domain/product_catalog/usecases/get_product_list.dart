// UseCase: GetProductListUseCase
// Responsible for retrieving a list of products from the repository.
// Returns Either<Failure, List<Product>>.
//
// Import stubs (resolve in your project):
// import 'package:dartz/dartz.dart';
// import 'package:your_project/src/core/failure.dart';
import '../../product_catalog/repositories/i_product_repository.dart';

class GetProductListUseCase {
  final IProductRepository repository;

  GetProductListUseCase(this.repository);

  /// Execute the usecase to fetch products.
  ///
  /// [page] and [pageSize] are optional pagination params.
  /// Returns Future<Either<Failure, List<Product>>>
  Future /* Either<Failure, List<Product>> */ call({int? page, int? pageSize}) {
    return repository.getProductList(page: page, pageSize: pageSize);
  }
}
