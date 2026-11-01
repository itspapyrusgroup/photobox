import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/widgets/base_dialog.dart';
import 'package:papyrusphotobox/features/order_editing_addons/view/widgets/order_form.dart';

Future<void> showOrderEditingAddonsDialog(BuildContext context) async {
  await showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (context) => BaseDialog(
      children: [
        SizedBox(
          width: 1206.h,
          height: 800.h,
          child: const OrderForm(),
        )
      ],
    ),
  );
}
