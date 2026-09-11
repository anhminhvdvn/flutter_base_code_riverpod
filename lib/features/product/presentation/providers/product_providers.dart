import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/network/dio_client.dart';
import '../../data/datasources/product_remote_data_source.dart';
import '../../data/repositories/product_repository_impl.dart';
import '../../domain/entities/product_entity.dart';
import '../../domain/repositories/product_repository.dart';
import '../../domain/usecases/get_product_usecase.dart';

part 'product_providers.g.dart';

// 1. Data Source Provider
@riverpod
ProductRemoteDataSource productRemoteDataSource(Ref ref) {
  final dio = ref.watch(dioProvider);
  return ProductRemoteDataSourceImpl(dio);
}

// 2. Repository Provider
@riverpod
ProductRepository productRepository(Ref ref) {
  final remoteDataSource = ref.watch(productRemoteDataSourceProvider);
  return ProductRepositoryImpl(remoteDataSource);
}

// 3. UseCase Provider
@riverpod
GetProductUseCase getProductUseCase(Ref ref) {
  final repository = ref.watch(productRepositoryProvider);
  return GetProductUseCase(repository);
}

// 4. Product List Provider (Tự động fetch data khi UI cần, quản lý AsyncValue)
@riverpod
Future<List<ProductEntity>> productList(Ref ref) async {
  final useCase = ref.watch(getProductUseCaseProvider);
  return useCase();
}
