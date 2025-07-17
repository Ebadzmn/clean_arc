import 'package:clean_todo/Filter_File/presentation/bloc/product_filter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductView extends StatelessWidget {
  const ProductView({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController _controller = TextEditingController();
    return Scaffold(
      body: SafeArea(
          child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _controller,
              decoration: const InputDecoration(labelText: 'Search'),
              onChanged: (value) {
                context.read<ProductFilterBloc>().add(LoadProductEvents(value));
              },
            ),
          ),
          Expanded(child: BlocBuilder<ProductFilterBloc, ProductFilterState>(
            builder: (context, state) {
              if (state is ProductLoading) {
                return Center(
                  child: CircularProgressIndicator(),
                );
              } else if (state is ProductLoaded) {
                if (state.products.isEmpty) {
                  return Center(
                    child: Text('No Product here'),
                  );
                }
                return ListView.builder(
                  itemCount: state.products.length,
                  itemBuilder: (context, index) {
                    final product = state.products[index];
                    return ListTile(
                      title: Text(product.name),
                      subtitle: Text(product.category),
                    );
                  },
                );
              } else if (state is ProductError) {
                return Center(
                  child: Text(state.message),
                );
              }
              return const SizedBox();
            },
          ))
        ],
      )),
    );
  }
}
