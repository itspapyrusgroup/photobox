import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/widgets/my_card.dart';
import 'package:papyrusphotobox/features/device_configurations/view/pages/booth_configuration_page/widgets/booth_configuration_form.dart';

class Body extends StatelessWidget {
  const Body({super.key});

  @override
  Widget build(BuildContext context) {
    return MyCard(
      header: Text(
        'Set Booth Name',
        style: TextStyle(
          color: MyColors.mineSharft,
          fontSize: 24.h,
          fontWeight: FontWeight.w500,
        ),
      ),
      expandChild: false,
      child: const BoothConfigurationForm(),
    );
  }
}
