import 'package:clean_todo/Filter_File/features/product_filter/data/datasources/product_remote_data_source.dart';
import 'package:clean_todo/Filter_File/features/product_filter/data/repositories/product_repository_impl.dart';
import 'package:clean_todo/Filter_File/features/product_filter/domain/repositories/product_repository.dart';
import 'package:clean_todo/Filter_File/features/product_filter/domain/usecases/get_filtered_products.dart';
import 'package:clean_todo/Filter_File/features/user/presentation/screens/user_screens.dart';
import 'package:clean_todo/Filter_File/presentation/bloc/product_filter_bloc.dart';
import 'package:clean_todo/Filter_File/presentation/pages/product_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  runApp(MyApp(prefs: prefs));
}

class MyApp extends StatelessWidget {
  final SharedPreferences prefs;
  const MyApp({super.key, required this.prefs});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: UserScreens(prefs: prefs),
    );
  }

  // This widget is the root of your application.
  // @override
  // Widget build(BuildContext context) {
  //   return BlocProvider(
  //     create: (_) => ProductFilterBloc(
  //       GetFilteredProducts(
  //         ProductRepositoryImpl(
  //           ProductRemoteDataSource(),
  //         ),
  //       ),
  //     )..add(LoadProductEvents('')), // initial load
  //     child: MaterialApp(
  //       title: 'Flutter Demo',
  //       home: ProductView(),
  //     ),
  //   );
  // }
}
