import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/widgets/async_value_widget.dart';
import 'package:papyrusphotobox/core/widgets/pressable.dart';
import 'package:papyrusphotobox/features/choose_branch/view/pages/unused_choose_branch_page/widgets/authentication_dialog.dart';
import 'package:papyrusphotobox/features/choose_branch/view/pages/unused_choose_branch_page/widgets/branch_card.dart';
import 'package:papyrusphotobox/features/choose_branch/viewmodel/unused_branch_viewmodel.dart';

class BranchList extends ConsumerWidget {
  const BranchList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = unusedGetBranchesProvider;

    return AsyncValueWidget(
      value: ref.watch(provider),
      refreshAction: () => ref.invalidate(provider),
      skipLoadingOnRefresh: true,
      data: (data) => RefreshIndicator(
        onRefresh: () => ref.refresh(provider.future),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 30).h,
          clipBehavior: Clip.none,
          child: Row(
            spacing: 24.h,
            mainAxisSize: MainAxisSize.min,
            children: data
                .map(
                  (i) => Pressable(
                    onTap: () =>
                        showAuthenticationDialog(context, i.branchCode),
                    child: BranchCard(
                      imageByte: i.image?.split(',').elementAtOrNull(1) != null
                          ? base64Decode(i.image!.split(',')[1])
                          : null,
                      name: i.branchName,
                    ),
                  ),
                )
                .toList(),
          ),
        ),
      ),
    );
  }
}
