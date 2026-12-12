import 'package:flutter/material.dart';
import 'package:papyrusphotobox/features/configurations/view/pages/configurations_page/widgets/design_assets_sync_section.dart';
import 'package:papyrusphotobox/features/configurations/view/pages/configurations_page/widgets/environment_configurations_form.dart';
import 'package:papyrusphotobox/features/configurations/view/pages/configurations_page/widgets/section.dart';

class EnvironmentConfigurationsBody extends StatelessWidget {
  const EnvironmentConfigurationsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      spacing: 30,
      children: const [
        Section(
          title: 'Environment Variables',
          child: EnvironmentConfigurationsForm(),
        ),
        DesignAssetsSyncSection(),
      ],
    );
  }
}
