import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/widgets/my_card.dart';
import 'package:papyrusphotobox/features/device_configurations/view/pages/service_type_configuration_page/widgets/service_type_configuration_form.dart';

class Body extends ConsumerWidget {
  const Body({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MyCard(
      header: Text(
        'Choose Service Type',
        style: TextStyle(
          color: MyColors.mineSharft,
          fontSize: 24.h,
          fontWeight: FontWeight.w500,
        ),
      ),
      child: const ServiceTypeConfigurationForm(),
    );
  }
}
