import 'package:papyrusphotobox/core/model/branch_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'branch_notifier.g.dart';

@Riverpod(keepAlive: true)
class BranchNotifier extends _$BranchNotifier {
  @override
  BranchModel? build() {
    return null;
  }

  void setBranch(BranchModel? branch) {
    state = branch;
  }
}
