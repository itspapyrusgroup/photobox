import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/widgets/my_card.dart';
import 'package:papyrusphotobox/features/choose_branch/view/pages/choose_branch_page/widgets/branch_auth_form.dart';

class Body extends StatelessWidget {
  const Body({super.key});

  @override
  Widget build(BuildContext context) {
    return MyCard(
      header: Text(
        'Set Branch',
        style: TextStyle(
          color: MyColors.mineSharft,
          fontSize: 24.h,
          fontWeight: FontWeight.w500,
        ),
      ),
      expandChild: false,
      child: const BranchAuthForm(),
    );
  }
}
