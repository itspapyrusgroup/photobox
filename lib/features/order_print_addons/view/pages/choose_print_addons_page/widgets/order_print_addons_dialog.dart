import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/widgets/base_dialog.dart';
import 'package:papyrusphotobox/features/order_print_addons/view/pages/choose_print_addons_page/widgets/order_form.dart';

Future<void> showOrderPrintAddonsDialog(BuildContext context) async {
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
