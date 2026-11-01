import 'package:collection/collection.dart';
import 'package:dart_mappable/dart_mappable.dart';
import 'package:papyrusphotobox/core/model/customer_model.dart';
import 'package:papyrusphotobox/features/order_editing_addons/model/order_item.dart';

part 'order_model.mapper.dart';

@MappableClass(caseStyle: CaseStyle.snakeCase)
class OrderModel with OrderModelMappable {
  const OrderModel({
    required this.branchId,
    required this.customer,
    required this.addOns,
    required this.taxRate,
  });

  final int branchId;
  final CustomerModel customer;
  final List<OrderItem> addOns;
  final double taxRate;

  OrderItem? getOrderItem(String addonId) {
    final result =
        addOns.firstWhereOrNull((item) => item.addon.addons.data.id == addonId);
    return result;
  }

  int get subtotal {
    final result = addOns.fold(
        0,
        (int sum, OrderItem item) =>
            sum + item.addon.addons.data.price * item.quantity);
    return result;
  }

  int get tax => (subtotal * taxRate).round();

  int get total {
    final originalTotal = subtotal + tax;

    // Total cannot be negative
    if (originalTotal < 0) return 0;

    return originalTotal;
  }

  String get transactionCategory => 'ADD-ON';
  bool get isQrPayment => true;
  String get paymentChannel => 'QRIS';
}
