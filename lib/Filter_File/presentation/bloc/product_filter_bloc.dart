import 'package:bloc/bloc.dart';
import 'package:clean_todo/Filter_File/core/error/failure.dart';
import 'package:clean_todo/Filter_File/features/product_filter/domain/entities/product.dart';
import 'package:clean_todo/Filter_File/features/product_filter/domain/usecases/get_filtered_products.dart';
import 'package:equatable/equatable.dart';

part 'product_filter_event.dart';
part 'product_filter_state.dart';

class ProductFilterBloc extends Bloc<ProductFilterEvent, ProductFilterState> {
  final GetFilteredProducts getFilteredProducts;
  ProductFilterBloc(this.getFilteredProducts) : super(ProductFilterInitial()) {
    on<LoadProductEvents>((event, emit) async {
      emit(ProductLoading());
      final result = await getFilteredProducts(event.query);
      result.fold((Failure) => emit(ProductError(Failure.message)),
          (products) => emit(ProductLoaded(products)));
      // TODO: implement event handler
    });
  }
}
