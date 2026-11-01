import 'package:dart_mappable/dart_mappable.dart';
import 'package:papyrusphotobox/features/order/model/order_model.dart';
import 'package:papyrusphotobox/features/order/model/order_payment_invoice_model.dart';

part 'order_viewmodel_state_model.mapper.dart';

enum OrderViewmodelStateModelUi { form, paymentMethods, vouchers }

@MappableClass(caseStyle: CaseStyle.snakeCase)
class OrderViewmodelStateModel with OrderViewmodelStateModelMappable {
  const OrderViewmodelStateModel({
    required this.activeServiceId,
    this.ui = OrderViewmodelStateModelUi.form,
    required this.order,
    this.orderPaymentInvoice,
  });

  final int activeServiceId;
  final OrderViewmodelStateModelUi ui;
  final OrderModel order;
  final OrderPaymentInvoiceModel? orderPaymentInvoice;
}
