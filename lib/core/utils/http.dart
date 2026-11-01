import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:papyrusphotobox/core/failure/failure.dart';
import 'package:papyrusphotobox/core/repositories/photobooth_workflow_repository.dart'
    as photobooth_workflow_repository
    show NextStatus, photoboothWorkflowRepositoryProvider;
import 'package:papyrusphotobox/core/viewmodel/photobooth_workflow_viewmodel.dart';

typedef NextStatus = photobooth_workflow_repository.NextStatus;

Future<Either<Failure, Object>> updateTransactionNextStatus(
  WidgetRef ref,
  NextStatus nextStatus,
) async {
  final transactionCode = ref.read(photoboothWorkflowViewmodelProvider
      .select((v) => v.transaction.transactionCode));
  return await ref
      .read(photobooth_workflow_repository.photoboothWorkflowRepositoryProvider)
      .updateNextStatus(
        transactionCode: transactionCode,
        nextStatus: nextStatus,
      );
}
