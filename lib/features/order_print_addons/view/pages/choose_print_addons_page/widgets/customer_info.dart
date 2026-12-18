import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/viewmodel/photobooth_workflow_viewmodel.dart';
import 'package:papyrusphotobox/features/order_print_addons/view/pages/choose_print_addons_page/widgets/customer_info_data.dart';

class CustomerInfo extends ConsumerWidget {
  const CustomerInfo({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final (email, name, phone, instagram) =
        ref.watch(photoboothWorkflowViewmodelProvider.select((v) => (
              v.transaction.customerEmail,
              v.transaction.customerName,
              v.transaction.customerPhone,
              v.transaction.customerInstagram
            )));

    return Column(
      spacing: 30.h,
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Data kamu',
          style: TextStyle(
            color: MyColors.mineSharft,
            fontSize: 24.h,
            fontWeight: FontWeight.w500,
          ),
        ),
        Column(
          spacing: 15.h,
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomerInfoData(label: 'Nama', value: name),
            CustomerInfoData(label: 'Nomor WhatsApp', value: phone),
            CustomerInfoData(label: 'Email', value: email),
            CustomerInfoData(label: 'Instagram', value: instagram),
          ],
        ),
      ],
    );
  }
}
