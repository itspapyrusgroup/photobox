import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:papyrusphotobox/core/network/app_http_client.dart';
import 'package:papyrusphotobox/core/constants/http.dart';
import 'package:papyrusphotobox/core/failure/failure.dart';
import 'package:papyrusphotobox/core/providers/configurations_notifier.dart';
import 'package:papyrusphotobox/core/utils/utils.dart';
import 'package:papyrusphotobox/features/order_print_addons/model/order_model.dart';
import 'package:papyrusphotobox/features/order_print_addons/model/order_payment_invoice_model.dart';
import 'package:papyrusphotobox/features/order_print_addons/model/package_addon_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'order_print_addons_repository.g.dart';

// ignore_for_file: constant_identifier_names
enum PaymentStatus { PENDING, PAID, FAILED }

@riverpod
OrderPrintAddonsRepository orderPrintAddonsRepository(Ref ref) =>
    OrderPrintAddonsRepository(ref);

class OrderPrintAddonsRepository {
  const OrderPrintAddonsRepository(this._ref);

  final Ref _ref;

  Future<Either<Failure, List<PackageAddonModel>>> getAddons(
    int packageId,
    AddonType type,
  ) async {
    final env = _ref.read(configurationsNotifierProvider).environment;
    final headers = await _ref.read(requiredHttpHeadersProvider.future);

    return handleHttp(
      request: () async => await appHttp.post(
        Uri.parse('${env.bffApiUrl}/dynamic/list'),
        headers: {'Content-Type': 'application/json', ...headers},
        body: jsonEncode({
          "table_name": "package_addons",
          "skip": 0,
          "limit": 100,
          "filter": {"package_id": packageId, "addons.type": type.toValue()},
        }),
      ),
      validate: (res) {
        if (res.statusCode < 200 || res.statusCode >= 300) {
          final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;
          return Left(ServerFailure(resBodyMap['message']));
        }
        return null;
      },
      parse: (res) {
        final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;
        final data = (resBodyMap['data']['data'] as List<dynamic>);
        final result =
            data.map((e) => PackageAddonModelMapper.fromMap(e)).toList();
        return result;
      },
    );
  }

  /// Returns an order payment invoice (OrderPaymentInvoiceModel) if success
  Future<Either<Failure, OrderPaymentInvoiceModel>> submitOrder(
    OrderModel order,
  ) async {
    final env = _ref.read(configurationsNotifierProvider).environment;
    final headers = await _ref.read(requiredHttpHeadersProvider.future);

    // Validations
    if (order.branchId == -1) {
      return Left(AppFailure('Branch ID is required'));
    }

    final data = jsonEncode({
      "branch_id": order.branchId,
      "amount": order.total,
      "qr_only":
          true, // jika transaction_category adalah "ADD_ON", maka qr_only harus true selain itu terserah tergantung pemilihan metode pembayaran
      "payment_channel": order.paymentChannel,
      "transaction_category":
          order.transactionCategory, // Enum: "PACKAGE", "ADD-ON".
      "items": [
        ...order.addOns.where((e) => e.quantity > 0).map((e) => {
              "id": e.id,
              "category": "ADD-ON",
              "name": e.addon.addons.data.name,
              "price": e.addon.addons.data.price * e.quantity,
              "quantity": e.quantity
            }),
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

  Future<Either<Failure, PaymentStatus>> getPaymentStatus(
    int branchId,
    String referenceId,
  ) async {
    final env = _ref.read(configurationsNotifierProvider).environment;
    final headers = await _ref.read(requiredHttpHeadersProvider.future);

    return handleHttp(
      request: () async => await appHttp.get(
        Uri.parse(
          '${env.bffApiUrl}/payment/request/status?branch_id=$branchId&reference_id=$referenceId',
        ),
        headers: {'Content-Type': 'application/json', ...headers},
      ),
      validate: (res) {
        if (res.statusCode < 200 || res.statusCode >= 300) {
          final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;
          return Left(ServerFailure(resBodyMap['message']));
        }
        return null;
      },
      parse: (res) {
        final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;
        final data = resBodyMap['data']['payment_status'] as String;
        final result = PaymentStatus.values.firstWhere((e) => e.name == data);
        return result;
      },
    );
  }
}
