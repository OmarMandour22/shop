import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/order_cubit.dart';
import '../cubit/order_state.dart';
import '../data/model/order_model.dart';

class OrdersView extends StatelessWidget {
  const OrdersView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Center(child: Text("My Orders")),
        centerTitle: true,
        backgroundColor: Colors.orange,
      ),
      body: BlocBuilder<OrdersCubit, OrderState>(
        builder: (context, state) {
          if (state is OrderInitial) {
            return const Center(
              child: Text("لا يوجد طلبات بعد 😅"),
            );
          }

          if (state is OrderLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (state is OrderError) {
            return Center(
              child: Text("حصل خطأ: ${state.error}"),
            );
          }

          if (state is OrderSuccess) {
            final List<OrderModel> orders = state.orders;

            if (orders.isEmpty) {
              return const Center(
                child: Text("لا يوجد طلبات بعد 🛒"),
              );
            }

            return ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: orders.length,
              itemBuilder: (context, index) {
                final order = orders[index];

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ExpansionTile(
                    title: Text(
                      "طلب رقم #${order.id}",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(

                      "الإجمالي: ${order.total} EGP",

                      style: const TextStyle(color: Colors.green),
                    ),
                    trailing: Text(
                      "${order.date.day}/${order.date.month}/${order.date.year}",
                      style: const TextStyle(fontSize: 12),
                    ),
                    children: [
                      // 🏠 عرض العنوان
                      ListTile(
                        leading: const Icon(Icons.location_on, color: Colors.orange),
                        title: const Text("العنوان"),
                        subtitle: Text(order.address ?? "لم يتم إدخال عنوان"),
                      ),
                      const Divider(),

                      // 🛒 المنتجات
                      ...order.items.map((item) {
                        return ListTile(
                          leading: Image.network(
                            item.image,
                            width: 40,
                            height: 40,
                            fit: BoxFit.cover,
                          ),
                          title: Text(item.name),
                          subtitle: Text(
                            "${item.price} EGP × ${item.quantity}",
                          ),
                          trailing: Text(
                            "${item.price * item.quantity} EGP",
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.orange,
                            ),
                          ),
                        );
                      }).toList(),
                    ],
                  ),
                );
              },
            );
          }

          return const Center(
            child: Text("مفيش حاجة للعرض 👀"),
          );
        },
      ),
    );
  }
}
