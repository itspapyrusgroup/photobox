import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:papyrusphotobox/core/constants/env.dart';
import 'package:papyrusphotobox/core/failure/failure.dart';
import 'package:papyrusphotobox/core/model/payment_status_model.dart';
import 'package:papyrusphotobox/core/providers/branch_notifier.dart';
import 'package:papyrusphotobox/features/order/model/addon_model.dart';
import 'package:papyrusphotobox/features/order/model/customer_model.dart';
import 'package:papyrusphotobox/features/order/model/order_item.dart';
import 'package:papyrusphotobox/features/order/model/order_model.dart';
import 'package:papyrusphotobox/features/order/model/order_payment_invoice_model.dart';
import 'package:papyrusphotobox/features/order/model/order_viewmodel_state_model.dart';
import 'package:papyrusphotobox/features/order/model/package_model.dart';
import 'package:papyrusphotobox/features/order/model/payment_methods_model.dart';
import 'package:papyrusphotobox/features/order/model/promotion_model.dart';
import 'package:papyrusphotobox/features/order/model/service_package_model.dart';
import 'package:papyrusphotobox/features/order/repositories/order_repository.dart';
import 'package:papyrusphotobox/features/order/repositories/promotion_repository.dart';
import 'package:papyrusphotobox/features/order/repositories/service_package_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'order_viewmodel.g.dart';

@riverpod
Future<List<ServicePackageModel>> getServicePackages(Ref ref) async {
  final branchId = ref.watch(branchNotifierProvider.select((v) => v?.branchId));
  final res = await ref
      .watch(servicePackageRepositoryProvider)
      .getServicePackages(branchId!);
  return res.fold((l) => throw l, (r) => r);
}

@riverpod
Future<List<AddonModel>> getAddons(Ref ref) async {
  final selectedPackage =
      ref.watch(orderViewmodelProvider.select((v) => v.order.package));
  return selectedPackage?.addOns ?? [];
}

@riverpod
Future<PaymentMethodsModel> getPaymentMethods(Ref ref) async {
  final branchId = ref.watch(branchNotifierProvider.select((v) => v?.branchId));
  final res = await ref
      .watch(servicePackageRepositoryProvider)
      .getPaymentMethods(branchId!);
  return res.fold((l) => throw l, (r) => r);
}

@riverpod
Future<List<PromotionModel>> getPromotions(Ref ref) async {
  final res = await ref.watch(promotionRepositoryProvider).getPromotions();
  return res.fold((l) => throw l, (r) => r);
}

@riverpod
Future<PaymentStatusModel> getPaymentStatus(Ref ref, String referenceId) async {
  final branchId = ref.watch(branchNotifierProvider.select((v) => v?.branchId));
  final res = await ref
      .watch(servicePackageRepositoryProvider)
      .getPaymentStatus(branchId!, referenceId);
  return res.fold((l) => throw l, (r) => r);
}

@riverpod
class OrderViewmodel extends _$OrderViewmodel {
  final _emptyState = OrderViewmodelStateModel(
    activeServiceId: 0,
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
  late OrderViewmodelStateModel _initialState = _emptyState;

  @override
  OrderViewmodelStateModel build() {
    final branchId =
        ref.watch(branchNotifierProvider.select((v) => v?.branchId));
    final serviceId = ref.watch(getServicePackagesProvider
        .select((v) => v.valueOrNull?.firstOrNull?.serviceId));

    _initialState = _emptyState.copyWith(
      activeServiceId: serviceId,
      order: _emptyState.order.copyWith(branchId: branchId),
    );

    debugPrint(
        '[OrderViewmodel] Using branchId ${_initialState.order.branchId}');

    return _initialState;
  }

  void setActiveService(int serviceId) {
    state = state.copyWith(activeServiceId: serviceId);
  }

  void unsetActiveService() {
    state = state.copyWith(activeServiceId: _emptyState.activeServiceId);
  }

  void setUi(OrderViewmodelStateModelUi ui) {
    state = state.copyWith(ui: ui);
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

  void setPackage(PackageModel package) {
    final selectedAddons = package.addOns.map(
      (addon) => OrderItem(
        id: addon.addOnId,
        name: addon.addOnName,
        price: addon.price,
        category: 'ADD-ON',
        quantity: 0,
      ),
    );

    state = state.copyWith(
      order: state.order.copyWith(
        package: package,
        addOns: selectedAddons.toList(),
      ),
    );
  }

  void unsetPackage() {
    state = state.copyWith(
      order: state.order.copyWith(
        package: _emptyState.order.package,
        addOns: _emptyState.order.addOns,
      ),
    );
  }

  void setAddonQty({required String addonId, required int qty}) {
    if (qty < 0) return;

    final selectedPackage = state.order.package;
    final selectedAddons = state.order.addOns.map(
      (item) => item.copyWith(quantity: item.id == addonId ? qty : null),
    );

    state = state.copyWith(
      order: state.order.copyWith(
        package: selectedPackage,
        addOns: selectedAddons.toList(),
      ),
    );
  }

  void setVoucher(PromotionModel? voucher) {
    state = state.copyWith(
      order: state.order.copyWith(
        voucher: voucher,
      ),
    );
  }

  void unsetVoucher() {
    state = state.copyWith(
      order: state.order.copyWith(
        voucher: _emptyState.order.voucher,
      ),
    );
  }

  void setPaymentMethod(PaymentMethodModel paymentMethod) {
    state = state.copyWith(
      order: state.order.copyWith(
        paymentMethod: paymentMethod,
      ),
    );
  }

  void setSubmitOrderResponse(OrderPaymentInvoiceModel orderPaymentInvoice) {
    state = state.copyWith(
      orderPaymentInvoice: orderPaymentInvoice,
    );
  }

  void reset() {
    state = _emptyState;
  }
}

@riverpod
class VoucherCodeApplication extends _$VoucherCodeApplication {
  @override
  Future<void> build() async {}

  Future<Either<Failure, PromotionModel>> applyVoucher(String code) async {
    state = const AsyncValue.loading();

    final order = ref.read(orderViewmodelProvider.select((v) => v.order));
    final res = await ref.read(promotionRepositoryProvider).getPromotionByCode(
          code,
          order.branchId,
          order.customer.phoneNumber,
          order.customer.email,
        );

    res.fold(
      (l) => state = AsyncValue.error(l, StackTrace.current),
      (r) => state = const AsyncValue.data(null),
    );

    return res;
  }
}

@riverpod
class OfflinePaymentMethodCheckingViewmodel
    extends _$OfflinePaymentMethodCheckingViewmodel {
  @override
  Future<void> build() async {}

  Future<Either<Failure, PaymentMethodModel?>> hasOfflinePaymentMethod() async {
    state = const AsyncValue.loading();

    final branchId =
        ref.read(branchNotifierProvider.select((v) => v?.branchId));
    if (branchId == null) {
      state = AsyncValue.error(
        AppFailure('Branch ID is null'),
        StackTrace.current,
      );
      return Left(AppFailure('Branch ID is null'));
    }

    final paymentMethodsRes = await ref
        .read(servicePackageRepositoryProvider)
        .getPaymentMethods(branchId);
    return paymentMethodsRes.fold(
      (l) {
        state = AsyncValue.error(l, StackTrace.current);
        return Left(AppFailure('Failed to check offline payment method'));
      },
      (paymentMethods) {
        final offlinePaymentMethod = paymentMethods.offline;
        state = const AsyncValue.data(null);
        return Right(offlinePaymentMethod);
      },
    );
  }
}

@riverpod
class OrderSubmission extends _$OrderSubmission {
  @override
  Future<void> build() async {}

  Future<Either<Failure, OrderPaymentInvoiceModel>> submitOrder() async {
    state = const AsyncValue.loading();

    final order = ref.read(orderViewmodelProvider.select((v) => v.order));
    final res = await ref.read(orderRepositoryProvider).submitOrder(order);

    res.fold(
      (l) => state = AsyncValue.error(l, StackTrace.current),
      (r) => state = const AsyncValue.data(null),
    );

    return res;
  }
}
