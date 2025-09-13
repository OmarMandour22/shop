import 'package:ecommers_app/core/utils/app_colore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/car_cubit/car_cubit.dart';
import '../cubit/car_cubit/car_state.dart';
import '../cubit/favorites_cubit/favorites_cubit.dart';

import '../data/model/car_model.dart';
import '../data/model/meun_response_model.dart';
import 'car_views.dart';

class CategoryProductsView extends StatelessWidget {
  const CategoryProductsView({super.key, required this.categoryModel});

  final CategoryModel categoryModel;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(categoryModel.title ?? '-'),
        actions: [
          // ✅ أيقونة العربة مع الـ Badge
          BlocBuilder<CartCubit, CartState>(
            builder: (context, state) {
              int count = 0;
              if (state is CartSuccess) {
                count = state.items.length;
              }

              return Stack(
                children: [
                  Container(
                    child: IconButton(
                      icon: const Icon(Icons.shopping_cart),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const CartScreen(),
                          ),
                        );
                      },
                    ),
                    decoration: BoxDecoration(

                      borderRadius: BorderRadius.circular(20),
                      color: AppColors.white

                    ),

                  ),
                  if (count > 0)
                    Positioned(
                      right: 6,
                      top: 6,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          "$count",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
        backgroundColor: AppColors.oraing,
      ),
      body: ListView.builder(
        itemCount: categoryModel.products?.length ?? 0,
        padding: const EdgeInsets.all(16),
        itemBuilder: (context, index) {
          final product = categoryModel.products![index];
          return ProductCard(product: product);
        },
      ),
    );
  }
}

// ✅ كارت المنتج
class ProductCard extends StatefulWidget {
  final ProductModel product;
  const ProductCard({super.key, required this.product});

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  int quantity = 1;

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    final isFav = context.watch<FavoritesCubit>().isFavorite(product.id ?? -1);

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      elevation: 4,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // صورة المنتج
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            child: Image.network(
              product.imagePath ?? '',
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              children: [
                // الاسم + السعر + المفضلة
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        product.name ?? '',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Text(
                      "${product.price ?? 0} EGP",
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.green,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    IconButton(
                      icon: Icon(
                        isFav ? Icons.favorite : Icons.favorite_border,
                        color: Colors.red,
                      ),
                      onPressed: () {
                        context.read<FavoritesCubit>().toggleFavorite(product);
                      },
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                // الكمية + زرار الإضافة
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.remove_circle, color: Colors.orange),
                          onPressed: () {
                            if (quantity > 1) {
                              setState(() => quantity--);
                            }
                          },
                        ),
                        Text("$quantity", style: const TextStyle(fontSize: 16)),
                        IconButton(
                          icon: const Icon(Icons.add_circle, color: Colors.orange),
                          onPressed: () {
                            setState(() => quantity++);
                          },
                        ),
                      ],
                    ),
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      icon: const Icon(Icons.shopping_cart_outlined),
                      label: const Text("Add"),
                      onPressed: () {
                        context.read<CartCubit>().addToCart(
                          CartItem(
                            productId: product.id ?? 0,
                            name: product.name ?? '',
                            price: product.price?.toDouble() ?? 0,
                            image: product.imagePath ?? '',
                            quantity: quantity,
                          ),
                        );
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("تم إضافة $quantity ${product.name}"),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
