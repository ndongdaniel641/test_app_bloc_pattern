import 'package:flutter_application_1/features/product/data/datasources/data_product_provider.dart';
import 'package:flutter_application_1/features/product/data/models/product_model.dart';
import 'package:flutter_application_1/features/product/data/repositories/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository {
  final DataProvider _dataProvider;
  ProductRepositoryImpl(this._dataProvider);
  @override
  Future<List<ProductModel>> getProducts() async {
    print("getProducts");
    print(_dataProvider.getProducts());
    return _dataProvider.getProducts();
  }

  @override
  Future<ProductModel> getProductById(int id) async {
    return _dataProvider.getProductById(id);
  }

  @override
  Future<void> addProduct(ProductModel product) async {
    return _dataProvider.addProduct(product);
  }

  @override
  Future<void> updateProduct(ProductModel product) async {
    return _dataProvider.updateProduct(product);
  }

  @override
  Future<void> deleteProduct(int id) async {
    return _dataProvider.deleteProduct(id);
  }
}
