import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/widgets/my_card.dart';
import 'package:papyrusphotobox/core/widgets/page_wrapper.dart';
import 'package:papyrusphotobox/features/configurations/view/pages/configurations_page/widgets/environment_configurations_form.dart';

class EnvironmentConfigurationPage extends StatelessWidget {
  const EnvironmentConfigurationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageWrapper(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(30).h,
        child: Center(
          child: SizedBox(
            width: 800.h,
            child: MyCard(
              header: Text(
                'Environment Configuration',
                style: TextStyle(
                  color: MyColors.mineSharft,
                  fontSize: 24.h,
                  fontWeight: FontWeight.w500,
                ),
              ),
              expandChild: false,
              child: const EnvironmentConfigurationsForm(),
            ),
          ),
        ),
      ),
    );
  }
}
