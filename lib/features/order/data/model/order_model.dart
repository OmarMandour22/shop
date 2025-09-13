import '../../../home/data/model/car_model.dart';

class OrderModel {
  final int id;
  final List<CartItem> items;
  final double total;
  final DateTime date;
  final String? address;
  final double? lat; // ✅ أضفنا خط العرض
  final double? lng; // ✅ أضفنا خط الطول

  OrderModel({
    required this.id,
    required this.items,
    required this.total,
    required this.date,
    this.address,
    this.lat,
    this.lng,
  });

  // من JSON
  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'] as int,
      items: (json['items'] as List<dynamic>)
          .map((e) => CartItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      total: (json['total'] as num).toDouble(),
      date: DateTime.parse(json['date']),
      address: json['address'] as String?,
      lat: (json['lat'] as num?)?.toDouble(),
      lng: (json['lng'] as num?)?.toDouble(),
    );
  }

  // إلى JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'items': items.map((e) => e.toJson()).toList(),
      'total': total,
      'date': date.toIso8601String(),
      'address': address,
      'lat': lat,
      'lng': lng,
    };
  }
}
