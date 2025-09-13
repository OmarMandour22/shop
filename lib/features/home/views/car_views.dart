import 'package:ecommers_app/core/utils/app_colore.dart';
import 'package:ecommers_app/features/location/views/location_views.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../order/cubit/order_cubit.dart';
import '../../order/views/order_views.dart';
import '../cubit/car_cubit/car_cubit.dart';
import '../cubit/car_cubit/car_state.dart';
import '../data/model/car_model.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Center(child: Text("Cart")),
        actions: [
          IconButton(
            onPressed: () async {
              final result = await Navigator.push<Map<String, dynamic>>(
                context,
                MaterialPageRoute(builder: (_) => const LocationView()),
              );

              if (result != null) {
                final lat = result["lat"] as double;
                final lng = result["lng"] as double;
                final address = result["address"] as String;

                context.read<CartCubit>().updateAddress(
                  address: address,
                  lat: lat,
                  lng: lng,
                );
              }
            },
            icon: const Icon(Icons.location_on),
          ),
        ],
        backgroundColor: AppColors.oraing,
      ),
      body: BlocBuilder<CartCubit, CartState>(
        builder: (context, state) {
          if (state is CartInitial ||
              (state is CartSuccess && state.items.isEmpty)) {
            return const Center(
              child: Text(
                "The cart is empty 🛒",
                style: TextStyle(fontSize: 30),
              ),
            );
          }

          if (state is CartSuccess) {
            return Column(
              children: [
                Padding(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: TextField(
                    readOnly: true,
                    decoration: InputDecoration(
                      hintText: state.address ??
                          "Type the address or pick from map",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      prefixIcon: const Icon(Icons.home),
                    ),
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: state.items.length,
                    itemBuilder: (context, index) {
                      final CartItem item = state.items[index];

                      return Card(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        child: ListTile(
                          leading: Image.network(
                            item.image,
                            width: 50,
                            height: 50,
                            fit: BoxFit.cover,
                          ),
                          title: Text(item.name),
                          subtitle: Text(
                            "${item.price} EGP x ${item.quantity} = ${item.price * item.quantity} EGP",
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.remove_circle,
                                    color: Colors.orange),
                                onPressed: () {
                                  if (item.quantity > 1) {
                                    context.read<CartCubit>().updateQuantity(
                                      item.productId,
                                      item.quantity - 1,
                                    );
                                  }
                                },
                              ),
                              Text("${item.quantity}"),
                              IconButton(
                                icon: const Icon(Icons.add_circle,
                                    color: Colors.orange),
                                onPressed: () {
                                  context.read<CartCubit>().updateQuantity(
                                    item.productId,
                                    item.quantity + 1,
                                  );
                                },
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete,
                                    color: Colors.red),
                                onPressed: () {
                                  context
                                      .read<CartCubit>()
                                      .removeFromCart(item.productId);
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(16)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 6,
                        offset: const Offset(0, -2),
                      )
                    ],
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Total:",
                            style: TextStyle(
                                fontSize: 25, fontWeight: FontWeight.bold),
                          ),
                          Text(
                            "${state.totalPrice} EGP",
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                          padding: const EdgeInsets.symmetric(
                              vertical: 12, horizontal: 20),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        icon: const Icon(Icons.check_circle_outline),
                        label: const Text(
                          "CheckOut",
                          style: TextStyle(fontSize: 16),
                        ),
                        onPressed: () {
                          if (state.address == null || state.address!.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content: Text("Please enter the address")),
                            );
                            return;
                          }

                          context.read<OrdersCubit>().addOrder(
                            state.items,
                            address: state.address!,
                            lat: state.lat!,
                            lng: state.lng!,
                          );

                          context.read<CartCubit>().clearCart();

                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const OrdersView(),
                            ),
                          );

                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("تم تسجيل الطلب بنجاح ✅"),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            );
          }

          if (state is CartError) {
            return Center(child: Text("حصل خطأ: ${state.error}"));
          }

          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
