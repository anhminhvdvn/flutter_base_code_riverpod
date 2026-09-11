import '../entities/product_entity.dart';
import '../repositories/product_repository.dart';

class GetProductUseCase {
  final ProductRepository _repository;

  const GetProductUseCase(this._repository);

  Future<List<ProductEntity>> call() {
    return _repository.getProducts();
  }
}
