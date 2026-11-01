import 'package:flutter/material.dart';
import 'package:papyrusphotobox/features/configurations/view/pages/configurations_page/widgets/environment_configurations_form.dart';
import 'package:papyrusphotobox/features/configurations/view/pages/configurations_page/widgets/section.dart';

class EnvironmentConfigurationsBody extends StatelessWidget {
  const EnvironmentConfigurationsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const Section(
      title: 'Environment Variables',
      child: EnvironmentConfigurationsForm(),
    );
  }
}
