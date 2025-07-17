part of 'product_filter_bloc.dart';

abstract class ProductFilterEvent extends Equatable {
  const ProductFilterEvent();

  @override
  List<Object> get props => [];
}

class LoadProductEvents extends ProductFilterEvent {
  final String query;

  LoadProductEvents(this.query);
}
