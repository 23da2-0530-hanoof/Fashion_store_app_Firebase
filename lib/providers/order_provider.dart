import 'package:flutter/material.dart';
import '../models/order_model.dart';
import '../repositories/order_repository.dart';

class OrderProvider extends ChangeNotifier {
  final OrderRepository _orderRepository;

  OrderProvider(this._orderRepository);

  Future<void> placeOrder(OrderModel order) async {
    await _orderRepository.placeOrder(order);
    notifyListeners();
  }

  Stream<List<OrderModel>> getUserOrders(String userId) {
    return _orderRepository.getUserOrders(userId);
  }
}
