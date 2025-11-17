part of 'product_bloc.dart';

abstract class ProductEvent extends Equatable {
  const ProductEvent();

  @override
  List<Object> get props => [];
}

class GetProductsEvent extends ProductEvent {}

class GetProductByIdEvent extends ProductEvent {
  final int id;
  const GetProductByIdEvent({required this.id});
}

class AddProductEvent extends ProductEvent {
  final ProductModel product;
  const AddProductEvent({required this.product});
}

class UpdateProductEvent extends ProductEvent {
  final ProductModel product;
  const UpdateProductEvent({required this.product});
}

class DeleteProductEvent extends ProductEvent {
  final int id;
  const DeleteProductEvent({required this.id});
}
