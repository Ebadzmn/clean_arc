import 'package:clean_todo/Filter_File/core/error/failure.dart';
import 'package:clean_todo/Filter_File/features/product_filter/domain/entities/product.dart';
import 'package:dartz/dartz.dart';

abstract class ProductRepository {
  Future<Either<Failure, List<Product>>> getFilteredProducts(String query);
}
