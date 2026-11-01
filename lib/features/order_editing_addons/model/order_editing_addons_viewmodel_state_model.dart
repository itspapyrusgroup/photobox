import 'package:dart_mappable/dart_mappable.dart';
import 'package:papyrusphotobox/features/order_editing_addons/model/order_model.dart';
import 'package:papyrusphotobox/features/order_editing_addons/model/order_payment_invoice_model.dart';

part 'order_editing_addons_viewmodel_state_model.mapper.dart';

@MappableClass(caseStyle: CaseStyle.snakeCase)
class OrderEditingAddonsViewmodelStateModel
    with OrderEditingAddonsViewmodelStateModelMappable {
  const OrderEditingAddonsViewmodelStateModel({
    required this.order,
    this.orderPaymentInvoice,
  });

  final OrderModel order;
  final OrderPaymentInvoiceModel? orderPaymentInvoice;
}
