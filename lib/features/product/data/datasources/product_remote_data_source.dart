import 'package:dio/dio.dart';

import '../../../../core/constants/api_endpoints.dart';
import '../models/product_model.dart';

abstract interface class ProductRemoteDataSource {
  Future<List<ProductModel>> getProducts();
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  final Dio _dio;

  ProductRemoteDataSourceImpl(this._dio);

  @override
  Future<List<ProductModel>> getProducts() async {
    final response = await _dio.get(ApiEndpoints.productsLimit(10));
    final list = response.data['products'] as List;
    return list.map((e) => ProductModel.fromJson(e as Map<String, dynamic>)).toList();
  }
}
