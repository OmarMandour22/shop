import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/model/car_model.dart';
import 'car_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartInitial());

  List<CartItem> _items = [];
  String? _address;
  double? _lat;
  double? _lng;

  // إضافة منتج للكارت
  void addToCart(CartItem item) {
    try {
      _items.add(item);
      emit(CartSuccess(
        List.from(_items),
        address: _address,
        lat: _lat,
        lng: _lng,
      ));
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }

  // حذف منتج
  void removeFromCart(int productId) {
    try {
      _items.removeWhere((item) => item.productId == productId);
      emit(CartSuccess(
        List.from(_items),
        address: _address,
        lat: _lat,
        lng: _lng,
      ));
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }

  // تعديل الكمية
  void updateQuantity(int productId, int newQuantity) {
    try {
      final index = _items.indexWhere((item) => item.productId == productId);
      if (index != -1) {
        _items[index] = _items[index].copyWith(quantity: newQuantity);
      }
      emit(CartSuccess(
        List.from(_items),
        address: _address,
        lat: _lat,
        lng: _lng,
      ));
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }

  // تحديث العنوان + اللوكيشن باستخدام named parameters
  void updateAddress({required String address, required double lat, required double lng}) {
    _address = address;
    _lat = lat;
    _lng = lng;
    emit(CartSuccess(
      List.from(_items),
      address: _address,
      lat: _lat,
      lng: _lng,
    ));
  }

  // تفريغ الكارت
  void clearCart() {
    _items.clear();
    _address = null;
    _lat = null;
    _lng = null;
    emit(CartSuccess(
      List.from(_items),
      address: _address,
      lat: _lat,
      lng: _lng,
    ));
  }
}
