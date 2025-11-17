import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_application_1/features/product/data/models/product_model.dart';
import 'package:flutter_application_1/features/product/data/repositories/product_repository.dart';

part 'product_event.dart';
part 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final ProductRepository _productRepository;
  ProductBloc(this._productRepository) : super(ProductInitial()) {
    on<ProductEvent>((event, emit) async {
      if (event is GetProductsEvent) {
        emit(ProductLoading());
        try {
          final products = await _productRepository.getProducts();
          emit(ProductLoaded(products: products));
        } catch (e) {
          emit(ProductError(message: e.toString()));
        }
      }
      if (event is GetProductByIdEvent) {
        emit(ProductLoading());
        try {
          final product = await _productRepository.getProductById(event.id);
          emit(ProductLoaded(products: [product]));
        } catch (e) {
          emit(ProductError(message: e.toString()));
        }
      }
      if (event is AddProductEvent) {
        emit(ProductLoading());
        try {
          await _productRepository.addProduct(event.product);
          emit(ProductLoaded(products: []));
        } catch (e) {
          emit(ProductError(message: e.toString()));
        }
      }
      if (event is UpdateProductEvent) {
        emit(ProductLoading());
        try {
          await _productRepository.updateProduct(event.product);
          emit(ProductLoaded(products: []));
        } catch (e) {
          emit(ProductError(message: e.toString()));
        }
      }
      if (event is DeleteProductEvent) {
        emit(ProductLoading());
        try {
          await _productRepository.deleteProduct(event.id);
          emit(ProductLoaded(products: []));
        } catch (e) {
          emit(ProductError(message: e.toString()));
        }
      }
    });
  }
}
