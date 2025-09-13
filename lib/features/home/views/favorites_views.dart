import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/favorites_cubit/favorites_cubit.dart';
import '../data/model/meun_response_model.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Favorites")),
      body: BlocBuilder<FavoritesCubit, List<ProductModel>>(
        builder: (context, favProducts) {
          if (favProducts.isEmpty) {
            return const Center(child: Text("مفيش منتجات في المفضلة ❤️"));
          }
          return ListView.builder(
            itemCount: favProducts.length,
            itemBuilder: (context, index) {
              final product = favProducts[index];
              return ListTile(
                leading: Image.network(
                  product.imagePath ?? '',
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                ),
                title: Text(product.name ?? ''),
                subtitle: Text("${product.price ?? 0} EGP"),
              );
            },
          );
        },
      ),
    );
  }
}
