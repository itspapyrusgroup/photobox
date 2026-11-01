import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/model/service_page_model.dart';
import 'package:papyrusphotobox/core/widgets/async_value_widget.dart';
import 'package:papyrusphotobox/core/widgets/pressable.dart';
import 'package:papyrusphotobox/core/widgets/themed_button.dart';
import 'package:papyrusphotobox/features/device_configurations/view/pages/service_type_configuration_page/widgets/service_type_option.dart';
import 'package:papyrusphotobox/features/device_configurations/viewmodel/device_configurations_viewmodel.dart';

class ServiceTypeConfigurationForm extends ConsumerStatefulWidget {
  const ServiceTypeConfigurationForm({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ServiceTypeConfigurationFormState();
}

class _ServiceTypeConfigurationFormState
    extends ConsumerState<ServiceTypeConfigurationForm> {
  ServicePageModel? _selectedServiceType;

  void _onSave() async {
    if (_selectedServiceType == null) return;

    final result = await ref
        .read(serviceTypeSubmissionViewmodelProvider.notifier)
        .saveServiceType(_selectedServiceType!);

    result.fold(
      (l) => debugPrint('Save error: $l'),
      (r) => debugPrint('Save success. Should redirect page.'),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = getServicePagesProvider;

    final isSaving = ref.watch(
        serviceTypeSubmissionViewmodelProvider.select((v) => v.isLoading));

    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: 30.h,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: AsyncValueWidget(
            value: ref.watch(provider),
            refreshAction: () => ref.invalidate(provider),
            skipLoadingOnRefresh: true,
            data: (data) => RefreshIndicator(
              onRefresh: () => ref.refresh(provider.future),
              child: ListView.builder(
                itemBuilder: (context, index) => Pressable(
                  onTap: () =>
                      setState(() => _selectedServiceType = data[index]),
                  child: ServiceTypeOption(
                    name: data[index].serviceTypeName,
                    isSelected: data[index].id == _selectedServiceType?.id,
                  ),
                ),
                itemCount: data.length,
              ),
            ),
          ),
        ),
        ThemedButton.primary(
          onPressed: _selectedServiceType != null && !isSaving ? _onSave : null,
          title: isSaving ? 'SAVING...' : 'SAVE',
        ),
      ],
    );
  }
}
