import 'package:dart_mappable/dart_mappable.dart';

part 'order_payment_invoice_model.mapper.dart';

@MappableClass(caseStyle: CaseStyle.snakeCase)
class OrderPaymentInvoiceModel with OrderPaymentInvoiceModelMappable {
  const OrderPaymentInvoiceModel({
    required this.referenceId,
    this.paymentStatus,
    this.id,
    this.qrString,
  });

  final String referenceId;

  /// Will be non-null for online payment and null for offline payment
  final String? paymentStatus;

  /// Will be non-null for QRIS payment
  final String? id;

  /// Will be non-null for QRIS payment
  final String? qrString;
}
