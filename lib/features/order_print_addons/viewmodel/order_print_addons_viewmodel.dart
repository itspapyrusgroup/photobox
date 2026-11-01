import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:papyrusphotobox/core/constants/env.dart';
import 'package:papyrusphotobox/core/failure/failure.dart';
import 'package:papyrusphotobox/core/model/customer_model.dart';
import 'package:papyrusphotobox/core/model/photos_submit_response_model.dart';
import 'package:papyrusphotobox/core/model/transaction_model.dart';
import 'package:papyrusphotobox/core/providers/branch_notifier.dart';
import 'package:papyrusphotobox/core/viewmodel/photobooth_workflow_viewmodel.dart';
import 'package:papyrusphotobox/features/order_print_addons/model/order_item.dart';
import 'package:papyrusphotobox/features/order_print_addons/model/order_model.dart';
import 'package:papyrusphotobox/features/order_print_addons/model/order_payment_invoice_model.dart';
import 'package:papyrusphotobox/features/order_print_addons/model/order_print_addons_viewmodel_state_model.dart';
import 'package:papyrusphotobox/features/order_print_addons/model/package_addon_model.dart';
import 'package:papyrusphotobox/features/order_print_addons/repositories/order_print_addons_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'order_print_addons_viewmodel.g.dart';

@riverpod
Future<List<PackageAddonModel>> getPrintAddons(Ref ref) async {
  final packageId = ref.watch(photoboothWorkflowViewmodelProvider
      .select((v) => v.transaction.packageId));
  final res = await ref
      .watch(orderPrintAddonsRepositoryProvider)
      .getAddons(packageId, AddonType.print);
  return res.fold((l) => throw l, (r) => r);
}

@riverpod
Future<PaymentStatus> getPaymentStatus(Ref ref, String referenceId) async {
  final branchId = ref.watch(branchNotifierProvider.select((v) => v?.branchId));
  final res = await ref
      .watch(orderPrintAddonsRepositoryProvider)
      .getPaymentStatus(branchId!, referenceId);
  return res.fold((l) => throw l, (r) => r);
}

@Riverpod(keepAlive: true)
class OrderPrintAddonsViewmodel extends _$OrderPrintAddonsViewmodel {
  late OrderPrintAddonsViewmodelStateModel _initialState = _emptyState;

  @override
  OrderPrintAddonsViewmodelStateModel build() {
    final branchId =
        ref.read(branchNotifierProvider.select((v) => v?.branchId));
    final transaction = ref.watch(
        photoboothWorkflowViewmodelProvider.select((v) => v.transaction));
    final customer = CustomerModel(
      email: transaction.customerEmail,
      name: transaction.customerName,
      phoneNumber: transaction.customerPhone,
      instagram: transaction.customerInstagram,
    );

    _initialState = _emptyState.copyWith(
      transaction: transaction,
      order: _emptyState.order.copyWith(branchId: branchId, customer: customer),
    );

    debugPrint(
        '[OrderPrintAddonsViewmodel] Using branchId ${_initialState.order.branchId}');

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

  void setPhotosSubmitResponse(PhotosSubmitResponseModel photosSubmitResponse) {
    state = state.copyWith(
      photoSubmissionResponse: photosSubmitResponse,
      applications: photosSubmitResponse
          .map((e) => PrintAddonApplicationModel(
                photoId: e.photoId,
                photoUrl: e.photoUrl,
              ))
          .toList(),
    );
  }

  void setAddonApplication({
    required String photoId,
    required PrintType printType,
    required int qty,
  }) {
    if (qty < 0) return;

    final updatedApplications = state.applications.map((app) {
      if (app.photoId != photoId) return app;
      return switch (printType) {
        PrintType.photoPaper => app.copyWith(photoPaperQty: qty),
        PrintType.sticker => app.copyWith(stickerQty: qty),
        PrintType.keyChain => app.copyWith(keyChainQty: qty),
        PrintType.poster => app.copyWith(posterQty: qty),
      };
    }).toList();

    state = state.copyWith(applications: updatedApplications);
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

  final _emptyState = OrderPrintAddonsViewmodelStateModel(
    transaction: const TransactionModel(
      transactionId: '',
      transactionCode: '',
      transactionStatus: TransactionStatus.takePicture,
      customerName: '',
      customerEmail: '',
      customerId: '',
      customerInstagram: '',
      customerPhone: '',
      packageId: 0,
      addonPrints: [],
      defaultPrints: PhotoPrintModel(
        printType: PrintType.photoPaper,
        quantity: 0,
      ),
      branchId: 0,
      serviceSettings: ServiceSettingsModel(
        maxPhotos: 0,
        sessionTimeout: 0,
        captureDelay: 0,
        continuousCapturing: false,
        previewTimeout: 0,
        retryLimit: 0,
        editablePhotos: 0,
        canvasSize: '',
        editDuration: 0,
        selectLimit: 0,
      ),
      photos: [],
    ),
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
    photoSubmissionResponse: null,
    orderPaymentInvoice: null,
    applications: [],
  );
}

@riverpod
class OrderPrintAddonsSubmission extends _$OrderPrintAddonsSubmission {
  @override
  Future<void> build() async {}

  Future<Either<Failure, OrderPaymentInvoiceModel>> submitOrder() async {
    state = const AsyncValue.loading();

    final order =
        ref.read(orderPrintAddonsViewmodelProvider.select((v) => v.order));
    final res =
        await ref.read(orderPrintAddonsRepositoryProvider).submitOrder(order);

    res.fold(
      (l) => state = AsyncValue.error(l, StackTrace.current),
      (r) => state = const AsyncValue.data(null),
    );

    return res;
  }
}
