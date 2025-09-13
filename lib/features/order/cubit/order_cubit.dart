import 'dart:convert';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../home/data/model/car_model.dart';
import '../data/model/order_model.dart';
import 'order_state.dart';

class OrdersCubit extends Cubit<OrderState> {
  OrdersCubit() : super(OrderInitial()) {
    loadOrders();
  }

  final List<OrderModel> _orders = [];
  int _counter = 0;

  // إضافة أوردر مع العنوان والـ lat/lng وحفظ دائم
  void addOrder(List<CartItem> items,
      {required String address, required double lat, required double lng}) async {
    try {
      emit(OrderLoading());

      final total = items.fold<double>(
        0,
            (sum, item) => sum + (item.price * item.quantity),
      );

      final order = OrderModel(
        id: ++_counter,
        items: List.from(items),
        total: total,
        date: DateTime.now(),
        address: address,
        lat: lat,
        lng: lng,
      );

      _orders.add(order);

      // ✅ حفظ دائم
      final prefs = await SharedPreferences.getInstance();
      prefs.setString('orders', jsonEncode(_orders.map((e) => e.toJson()).toList()));

      emit(OrderSuccess(List.from(_orders)));
    } catch (e) {
      emit(OrderError("فشل إضافة الأوردر: $e"));
    }
  }

  // تحميل كل الأوردرات من SharedPreferences
  void loadOrders() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final ordersString = prefs.getString('orders');
      if (ordersString != null) {
        final decoded = jsonDecode(ordersString) as List<dynamic>;
        _orders.clear();
        _orders.addAll(decoded.map((e) => OrderModel.fromJson(e as Map<String, dynamic>)));

        // تحديث الـ counter
        if (_orders.isNotEmpty) {
          _counter = _orders.map((e) => e.id).reduce((a, b) => a > b ? a : b);
        }
      }
      emit(OrderSuccess(List.from(_orders)));
    } catch (e) {
      emit(OrderError("فشل تحميل الأوردرات: $e"));
    }
  }
}
