import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:papyrusphotobox/core/network/app_http_client.dart';
import 'package:papyrusphotobox/core/constants/http.dart';
import 'package:papyrusphotobox/core/failure/failure.dart';
import 'package:papyrusphotobox/core/providers/configurations_notifier.dart';
import 'package:papyrusphotobox/core/utils/utils.dart';
import 'package:papyrusphotobox/features/order/model/order_model.dart';
import 'package:papyrusphotobox/features/order/model/order_payment_invoice_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'order_repository.g.dart';

@riverpod
OrderRepository orderRepository(Ref ref) => OrderRepository(ref);

class OrderRepository {
  const OrderRepository(this._ref);

  final Ref _ref;

  /// Returns an order payment invoice (OrderPaymentInvoiceModel) if success
  Future<Either<Failure, OrderPaymentInvoiceModel>> submitOrder(
    OrderModel order,
  ) async {
    final env = _ref.read(configurationsNotifierProvider).environment;
    final headers = await _ref.read(requiredHttpHeadersProvider.future);

    // Validations
    if (order.package == null) {
      return Left(AppFailure('Package is required'));
    }
    if (order.paymentMethod == null) {
      return Left(AppFailure('Payment method is required'));
    }
    if (order.branchId == -1) {
      return Left(AppFailure('Branch ID is required'));
    }

    final data = jsonEncode({
      "branch_id": order.branchId,
      "amount": order.total,
      "qr_only": order.isQrisPayment,
      "payment_channel": order.paymentMethod!.channelCode,
      "transaction_category": order.transactionCategory,
      "items": [
        {
          "id": order.package!.packageId,
          "category": "PACKAGE",
          "name": order.package!.packageName,
          "price": order.package!.price,
          "quantity": 1
        },
        ...order.addOns.where((e) => e.quantity > 0).map((e) => {
              "id": e.id,
              "category": "ADD-ON",
              "name": e.name,
              "price": e.price * e.quantity,
              "quantity": e.quantity
            }),
        if (order.promotionDiscount > 0)
          {
            "id": order.package!.promotion?.id,
            "category": "DISCOUNT",
            "name": order.package!.promotion?.name,
            "price": order.promotionDiscount,
            "quantity": 1,
          },
        if (order.voucherDiscount > 0)
          {
            "id": order.voucher!.id,
            "category": "DISCOUNT",
            "name": order.voucher!.name,
            "price": order.voucherDiscount,
            "quantity": 1,
          },
        if (order.taxRate != 0)
          {
            "id": null,
            "name": "Tax ${(order.taxRate * 100).round()}%",
            "price": order.tax,
            "quantity": 1,
            "category": "TAX",
          }
      ],
      "customer": {
        "name": order.customer.name,
        "email": order.customer.email,
        "phone_number": order.customer.phoneNumber,
        "instagram": order.customer.instagram
      }
    });

    debugPrint('[submitOrder()] Request body: $data');

    return handleHttp(
      request: () async => await appHttp.post(
        Uri.parse('${env.bffApiUrl}/payment/request/invoice'),
        headers: {'Content-Type': 'application/json', ...headers},
        body: data,
      ),
      validate: (res) {
        debugPrint('[submitOrder()] Response body: ${res.body}');

        if (res.statusCode < 200 || res.statusCode >= 300) {
          final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;
          return Left(ServerFailure(resBodyMap['message']));
        }
        return null;
      },
      parse: (res) {
        debugPrint('[submitOrder()] Response body: ${res.body}');

        final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;
        final resBodyMapData = (resBodyMap['data'] as Map<String, dynamic>);
        final result = OrderPaymentInvoiceModelMapper.fromMap(resBodyMapData);
        return result;
      },
    );
  }
}
