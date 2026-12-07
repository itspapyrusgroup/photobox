import 'package:fpdart/fpdart.dart';
import 'package:papyrusphotobox/core/failure/failure.dart';
import 'package:papyrusphotobox/core/model/transaction_model.dart';
import 'package:papyrusphotobox/core/providers/device_configurations_notifier.dart';
import 'package:papyrusphotobox/core/providers/device_notifier.dart';
import 'package:papyrusphotobox/core/utils/platform.dart';
import 'package:papyrusphotobox/features/transaction_scan/repositories/transaction_scan_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'transaction_scan_viewmodel.g.dart';

@riverpod
class TransactionGetterViewmodel extends _$TransactionGetterViewmodel {
  @override
  Future<void> build() async {}

  Future<Either<Failure, TransactionModel>> getTransaction({
    required String transactionCode,
    required TransactionStatus transactionStatus,
  }) async {
    state = const AsyncValue.loading();

    final deviceConfigurations = ref.read(deviceConfigurationsNotifierProvider);
    final serviceTypeName = deviceConfigurations.serviceType?.serviceTypeName;
    final boothName = deviceConfigurations.boothName;
    final device = ref.read(deviceNotifierProvider)!;
    final res =
        await ref.read(transactionScanRepositoryProvider).getTransaction(
              branchId: device.branchId,
              deviceId: device.deviceId,
              transactionCode: transactionCode,
              boothName: isCustomerPlatform ? null : boothName,
              serviceType: isCustomerPlatform ? null : serviceTypeName,
              currentProcess: transactionStatus,
            );

    // Invalid codes and booth mismatches are handled inline by the scanner.
    // Keep this provider in data state so its error widget does not replace
    // the scanner and prevent another attempt.
    state = const AsyncValue.data(null);

    return res;
  }
}
