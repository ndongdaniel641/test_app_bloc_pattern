import 'package:dio/dio.dart';
import 'package:flutter_application_1/features/product/data/datasources/data_product_provider.dart';
import 'package:flutter_application_1/features/product/data/models/product_model.dart';

class DataProviderImpl implements DataProvider {
  final Dio _dio = Dio(BaseOptions(baseUrl: "http://localhost:8088"));
  // final Dio _dio =
  //     Dio(
  //         BaseOptions(baseUrl: "http://10.0.2.2:8088"),
  //       )
  //       ..interceptors.add(
  //         LogInterceptor(
  //           request: true,
  //           requestBody: true,
  //           requestHeader: true,
  //           responseBody: true,
  //           responseHeader: false,
  //           error: true,
  //           logPrint: (obj) => print("🛰️ DIO LOG: $obj"),
  //         ),
  //       );

  @override
  Future<List<ProductModel>> getProducts() async {
    try {
      final response = await _dio.get("/products");
      final List<dynamic> data = response.data;
      return data.map((json) => ProductModel.fromJson(json)).toList();
    } catch (e) {
      throw Exception("Failed to load products $e");
    }
  }

  @override
  Future<ProductModel> getProductById(int id) async {
    try {
      final response = await _dio.get("/products/$id");
      final dynamic data = response.data;
      return ProductModel.fromJson(data);
    } catch (e) {
      throw Exception("Failed to load product $e");
    }
  }

  @override
  Future<void> addProduct(ProductModel product) async {
    try {
      await _dio.post("/products", data: product.toJson());
    } catch (e) {
      throw Exception("Failed to add product $e");
    }
  }

  @override
  Future<void> updateProduct(ProductModel product) async {
    try {
      await _dio.put("/products/${product.id}", data: product.toJson());
    } catch (e) {
      throw Exception("Failed to update product $e");
    }
  }

  @override
  Future<void> deleteProduct(int id) async {
    try {
      await _dio.delete("/products/$id");
    } catch (e) {
      throw Exception("Failed to delete product $e");
    }
  }
}
