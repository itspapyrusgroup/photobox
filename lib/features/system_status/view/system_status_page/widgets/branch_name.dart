import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:papyrusphotobox/core/providers/branch_notifier.dart';
import 'package:papyrusphotobox/features/system_status/view/system_status_page/widgets/system_status_row.dart';

class BranchName extends ConsumerWidget {
  const BranchName({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final branchName =
        ref.watch(branchNotifierProvider.select((v) => v?.branchName));

    return SystemStatusRow(
      name: 'Branch Name',
      status: branchName ?? 'Unknown',
    );
  }
}
