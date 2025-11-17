import 'package:flutter_application_1/features/product/data/models/product_model.dart';

abstract class ProductRepository {
  Future<List<ProductModel>> getProducts() async {
    return [];
  }

  Future<ProductModel> getProductById(int id) async {
    return ProductModel(id: 0, name: '', quantity: 0, price: 0);
  }

  Future<void> addProduct(ProductModel product) async {}
  Future<void> updateProduct(ProductModel product) async {}
  Future<void> deleteProduct(int id) async {}
}
