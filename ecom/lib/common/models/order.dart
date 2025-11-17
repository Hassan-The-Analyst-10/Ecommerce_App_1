import 'package:flutter/foundation.dart';
import 'product.dart';

enum OrderStatus { pending, accepted, rejected }

class OrderItem {
  final Product product;
  final int quantity;

  OrderItem({
    required this.product,
    required this.quantity,
  });
}

class Order {
  final String id;
  final List<OrderItem> items;
  final double total;
  final DateTime createdAt;
  OrderStatus status;

  Order({
    required this.id,
    required this.items,
    required this.total,
    required this.createdAt,
    this.status = OrderStatus.pending,
  });
}
