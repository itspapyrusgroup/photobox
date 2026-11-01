import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/widgets/async_value_widget.dart';
import 'package:papyrusphotobox/core/widgets/page_header_with_back_button.dart';
import 'package:papyrusphotobox/core/widgets/page_wrapper.dart';
import 'package:papyrusphotobox/features/order/view/pages/choose_product_page/widgets/headline.dart';
import 'package:papyrusphotobox/features/order/view/pages/choose_product_page/widgets/package_list.dart';
import 'package:papyrusphotobox/features/order/view/pages/choose_product_page/widgets/service_selector.dart';
import 'package:papyrusphotobox/features/order/viewmodel/order_viewmodel.dart';

class ChooseProductPage extends ConsumerWidget {
  const ChooseProductPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = getServicePackagesProvider;

    return PageWrapper(
      padding: const EdgeInsets.symmetric(vertical: 30).h,
      child: Column(
        spacing: 30.h,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const PageHeaderWithBackButton(),
          Expanded(
            child: AsyncValueWidget(
              value: ref.watch(provider),
              refreshAction: () => ref.invalidate(provider),
              skipLoadingOnRefresh: true,
              data: (data) => RefreshIndicator(
                onRefresh: () => ref.refresh(provider.future),
                child: Column(
                  spacing: 30.h,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Headline(),
                    const ServiceSelector(),
                    const Expanded(child: PackageList()),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
