import '../../data/model/car_model.dart';

abstract class CartState {}

class CartInitial extends CartState {}

class CartLoading extends CartState {}

class CartSuccess extends CartState {
  final List<CartItem> items;
  final String? address;
  final double? lat;
  final double? lng;

  CartSuccess(this.items, {this.address, this.lat, this.lng});

  double get totalPrice =>
      items.fold(0, (sum, item) => sum + item.price * item.quantity);

  CartSuccess copyWith({
    List<CartItem>? items,
    String? address,
    double? lat,
    double? lng,
  }) {
    return CartSuccess(
      items ?? this.items,
      address: address ?? this.address,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
    );
  }
}

class CartError extends CartState {
  final String error;

  CartError(this.error);
}
