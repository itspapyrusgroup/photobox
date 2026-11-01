import 'package:dart_mappable/dart_mappable.dart';

part 'payment_methods_model.mapper.dart';

@MappableClass(caseStyle: CaseStyle.snakeCase)
class PaymentMethodsModel with PaymentMethodsModelMappable {
  const PaymentMethodsModel({
    this.bankTransfer,
    this.retailOutlet,
    this.ewallet,
    this.qris,
    this.directDebit,
    this.paylater,
    this.creditCard,
    this.offline,
  });

  final List<PaymentMethodModel>? bankTransfer;
  final List<PaymentMethodModel>? retailOutlet;
  final List<PaymentMethodModel>? ewallet;
  final List<PaymentMethodModel>? qris;
  final List<PaymentMethodModel>? directDebit;
  final List<PaymentMethodModel>? paylater;
  final List<PaymentMethodModel>? creditCard;
  final PaymentMethodModel? offline;
}

@MappableClass(caseStyle: CaseStyle.snakeCase)
class PaymentMethodModel with PaymentMethodModelMappable {
  const PaymentMethodModel({
    required this.branchId,
    required this.channelCode,
    this.image,
    required this.paymentChannel,
    required this.paymentMethodId,
  });

  final int branchId;
  final String channelCode;

  /// Contains Base64-encoded image data.
  /// E.g., "data:image/png;base64,iVBORw0KGgoAA..."
  final String? image;
  final String paymentChannel;
  final String paymentMethodId;
}
