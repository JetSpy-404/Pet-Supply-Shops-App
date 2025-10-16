// UseCase: GetProductDetailsUseCase
// Responsible for retrieving a single product's details by id.
// Returns Either<Failure, Product>.
//
// import 'package:dartz/dartz.dart';
// import 'package:your_project/src/core/failure.dart';
import '../../product_catalog/repositories/i_product_repository.dart';

class GetProductDetailsUseCase {
  final IProductRepository repository;

  GetProductDetailsUseCase(this.repository);

  /// Execute the usecase to fetch product details for [productId].
  /// Returns Future<Either<Failure, Product>>
  Future /* Either<Failure, Product> */ call({required String productId}) {
    return repository.getProductDetails(productId: productId);
  }
}
