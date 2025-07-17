import 'package:clean_todo/Filter_File/features/product_filter/data/models/product_model.dart';

class ProductRemoteDataSource {
  Future<List<ProductModel>> getAllProduct() async {
    await Future.delayed(Duration(milliseconds: 500));

    return [
      ProductModel(
          id: '1', name: 'iPhone', category: 'Electronics', price: 999.99),
      ProductModel(id: '2', name: 'T-Shirt', category: 'Fashion', price: 29.99),
      ProductModel(id: '3', name: 'Shoes', category: 'Fashion', price: 79.99),
      ProductModel(
          id: '4', name: 'MacBook', category: 'Electronics', price: 1499.99),
    ];
  }
}
