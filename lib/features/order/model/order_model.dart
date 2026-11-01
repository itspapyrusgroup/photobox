import 'package:dart_mappable/dart_mappable.dart';
import 'package:papyrusphotobox/core/utils/utils.dart';
import 'package:papyrusphotobox/features/order/model/customer_model.dart';
import 'package:papyrusphotobox/features/order/model/order_item.dart';
import 'package:papyrusphotobox/features/order/model/package_model.dart';
import 'package:papyrusphotobox/features/order/model/payment_methods_model.dart';
import 'package:papyrusphotobox/features/order/model/promotion_model.dart';

part 'order_model.mapper.dart';

@MappableClass(caseStyle: CaseStyle.snakeCase)
class OrderModel with OrderModelMappable {
  const OrderModel({
    required this.branchId,
    required this.customer,
    this.package,
    required this.addOns,
    this.voucher,
    required this.taxRate,
    this.paymentMethod,
  });

  final int branchId;
  final CustomerModel customer;
  final PackageModel? package;
  final List<OrderItem> addOns;
  final PromotionModel? voucher;
  final double taxRate;
  final PaymentMethodModel? paymentMethod;

  int get subtotal {
    final packagePrice = package?.price ?? 0;
    final addOnsPrice =
        addOns.fold(0, (sum, item) => sum + item.price * item.quantity);
    return packagePrice + addOnsPrice;
  }

  int get promotionDiscount {
    if (package?.promotion == null) return 0;
    return getDiscountInNominal(package!.promotion!, subtotal).round();
  }

  int get voucherDiscount {
    if (voucher == null) return 0;
    return getDiscountInNominal(voucher, subtotal - promotionDiscount).round();
  }

  int get tax =>
      ((subtotal - promotionDiscount - voucherDiscount) * taxRate).round();

  int get total {
    final originalTotal = subtotal - promotionDiscount - voucherDiscount + tax;

    // Total cannot be negative
    if (originalTotal < 0) return 0;

    return originalTotal;
  }

  String get transactionCategory => 'PACKAGE';
  bool get isOfflinePayment =>
      (paymentMethod?.paymentChannel ?? '').toUpperCase() == 'OFFLINE';
  bool get isQrisPayment =>
      (paymentMethod?.paymentChannel ?? '').toUpperCase() == "QRIS";
}
