import 'package:clean_todo/Filter_File/core/error/failure.dart';
import 'package:clean_todo/Filter_File/features/product_filter/data/datasources/product_remote_data_source.dart';
import 'package:clean_todo/Filter_File/features/product_filter/domain/entities/product.dart';
import 'package:clean_todo/Filter_File/features/product_filter/domain/repositories/product_repository.dart';
import 'package:dartz/dartz.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource remoteDataSource;

  ProductRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<Product>>> getFilteredProducts(
      String query) async {
    try {
      final allProduct = await remoteDataSource.getAllProduct();
      final filtered = allProduct
          .where((Product) =>
              Product.name.toLowerCase().contains(query.toLowerCase()))
          .toList();
      return Right(filtered);
    } catch (e) {
      return Left(ServerFailure('Failed to load product'));
    }
  }
}
