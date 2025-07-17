import 'package:clean_todo/Filter_File/core/error/failure.dart';
import 'package:clean_todo/Filter_File/features/product_filter/domain/entities/product.dart';
import 'package:clean_todo/Filter_File/features/product_filter/domain/repositories/product_repository.dart';
import 'package:dartz/dartz.dart';

class GetFilteredProducts {
  final ProductRepository repository;

  GetFilteredProducts(this.repository);

  Future<Either<Failure, List<Product>>> call(String query) {
    return repository.getFilteredProducts(query);
  }
}
