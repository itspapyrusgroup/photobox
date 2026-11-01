import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/widgets/page_wrapper.dart';
import 'package:papyrusphotobox/features/device_configurations/view/pages/booth_configuration_page/widgets/body.dart';

class BoothConfigurationPage extends StatelessWidget {
  const BoothConfigurationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageWrapper(
      padding: const EdgeInsets.all(80).h,
      child: Center(
        child: SizedBox(
          width: 800.h,
          child: const Body(),
        ),
      ),
    );
  }
}
