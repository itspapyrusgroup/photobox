import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:papyrusphotobox/core/constants/env.dart';
import 'package:papyrusphotobox/core/failure/failure.dart';
import 'package:papyrusphotobox/core/model/customer_model.dart';
import 'package:papyrusphotobox/core/model/payment_status_model.dart';
import 'package:papyrusphotobox/core/providers/branch_notifier.dart';
import 'package:papyrusphotobox/core/viewmodel/photobooth_workflow_viewmodel.dart';
import 'package:papyrusphotobox/features/order_editing_addons/model/order_editing_addons_viewmodel_state_model.dart';
import 'package:papyrusphotobox/features/order_editing_addons/model/order_item.dart';
import 'package:papyrusphotobox/features/order_editing_addons/model/order_model.dart';
import 'package:papyrusphotobox/features/order_editing_addons/model/order_payment_invoice_model.dart';
import 'package:papyrusphotobox/features/order_editing_addons/model/package_addon_model.dart';
import 'package:papyrusphotobox/features/order_editing_addons/repositories/order_editing_addons_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'order_editing_addons_viewmodel.g.dart';

@riverpod
Future<List<PackageAddonModel>> getEditingTimerAddons(Ref ref) async {
  final packageId = ref.watch(photoboothWorkflowViewmodelProvider
      .select((v) => v.transaction.packageId));
  final res = await ref
      .watch(orderEditingAddonsRepositoryProvider)
      .getAddons(packageId, AddonType.timerEditing);
  return res.fold((l) => throw l, (r) => r);
}

@riverpod
Future<PaymentStatus> getPaymentStatus(Ref ref, String referenceId) async {
  final branchId = ref.watch(branchNotifierProvider.select((v) => v?.branchId));
  final res = await ref
      .watch(orderEditingAddonsRepositoryProvider)
      .getPaymentStatus(branchId!, referenceId);
  return res.fold((l) => throw l, (r) => r);
}

@riverpod
class OrderEditingAddonsViewmodel extends _$OrderEditingAddonsViewmodel {
  late OrderEditingAddonsViewmodelStateModel _initialState = _emptyState;

  @override
  OrderEditingAddonsViewmodelStateModel build() {
    final branchId =
        ref.read(branchNotifierProvider.select((v) => v?.branchId));
    final customer = ref
        .read(photoboothWorkflowViewmodelProvider.select((v) => CustomerModel(
              email: v.transaction.customerEmail,
              name: v.transaction.customerName,
              phoneNumber: v.transaction.customerPhone,
              instagram: v.transaction.customerInstagram,
            )));

    _initialState = _emptyState.copyWith(
      order: _emptyState.order.copyWith(branchId: branchId, customer: customer),
    );

    debugPrint(
        '[OrderEditingAddonsViewmodel] Using branchId ${_initialState.order.branchId}');

    return _initialState;
  }

  void setOrderCustomer({
    required String name,
    required String email,
    required String phoneNumber,
    required String instagram,
  }) {
    state = state.copyWith(
      order: state.order.copyWith(
        customer: state.order.customer.copyWith(
          email: email,
          name: name,
          phoneNumber: phoneNumber,
          instagram: instagram,
        ),
      ),
    );
  }

  void setAddonQty({required PackageAddonModel addon, required int qty}) {
    if (qty < 0) return;

    // Remove addon
    if (qty == 0) {
      final updatedAddons = state.order.addOns
          .where((item) => item.id != addon.addons.data.id)
          .toList();
      state =
          state.copyWith(order: state.order.copyWith(addOns: updatedAddons));
      return;
    }

    // Add new addon
    final exists = state.order.addOns
        .where((item) => item.id == addon.addons.data.id)
        .isNotEmpty;
    if (!exists) {
      final newAddon = OrderItem(
        id: addon.addons.data.id,
        addon: addon,
        quantity: qty,
      );
      state = state.copyWith(
        order: state.order.copyWith(addOns: [...state.order.addOns, newAddon]),
      );
      return;
    }

    // Update existing addon
    final updatedAddons = state.order.addOns.map((item) {
      if (item.id != addon.addons.data.id) return item;
      return item.copyWith(quantity: qty);
    }).toList();
    state = state.copyWith(order: state.order.copyWith(addOns: updatedAddons));
  }

  void setSubmitOrderResponse(OrderPaymentInvoiceModel orderPaymentInvoice) {
    state = state.copyWith(orderPaymentInvoice: orderPaymentInvoice);
  }

  void reset() {
    state = _emptyState;
  }
}

@riverpod
class OrderEditingAddonsSubmission extends _$OrderEditingAddonsSubmission {
  @override
  Future<void> build() async {}

  Future<Either<Failure, OrderPaymentInvoiceModel>> submitOrder() async {
    state = const AsyncValue.loading();

    final order =
        ref.read(orderEditingAddonsViewmodelProvider.select((v) => v.order));
    final res =
        await ref.read(orderEditingAddonsRepositoryProvider).submitOrder(order);

    res.fold(
      (l) => state = AsyncValue.error(l, StackTrace.current),
      (r) => state = const AsyncValue.data(null),
    );

    return res;
  }
}

final _emptyState = OrderEditingAddonsViewmodelStateModel(
  order: OrderModel(
    branchId: 0,
    customer: CustomerModel(
      name: Env.APP_ENV == 'development' ? 'Hary' : '',
      email: Env.APP_ENV == 'development' ? 'hary.suryanto01@gmail.com' : '',
      phoneNumber: Env.APP_ENV == 'development' ? '089123874713' : '',
      instagram: '',
    ),
    addOns: [],
    taxRate: 0.0,
  ),
);
