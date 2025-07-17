part of 'product_filter_bloc.dart';

abstract class ProductFilterState extends Equatable {
  const ProductFilterState();

  @override
  List<Object> get props => [];
}

final class ProductFilterInitial extends ProductFilterState {}

final class ProductLoading extends ProductFilterState {}

final class ProductLoaded extends ProductFilterState {
  final List<Product> products;
  ProductLoaded(this.products);

  @override
  List<Object> get props => [products];
}

class ProductError extends ProductFilterState {
  final String message;
  ProductError(this.message);
}
