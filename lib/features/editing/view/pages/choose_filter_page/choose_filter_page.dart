import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/widgets/page_wrapper.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_filter_page/widgets/body.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_filter_page/widgets/footer.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_filter_page/widgets/header.dart';
import 'package:papyrusphotobox/features/editing/view/widget/editor_page_wrapper.dart';
import 'package:papyrusphotobox/features/editing/viewmodel/editing_viewmodel.dart';

class ChooseFilterPage extends ConsumerStatefulWidget {
  const ChooseFilterPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ChooseFilterPageState();
}

class _ChooseFilterPageState extends ConsumerState<ChooseFilterPage> {
  @override
  initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref
          .read(editingViewmodelProvider.notifier)
          .startFilterCategoriesListener();
    });
  }

  @override
  Widget build(BuildContext context) {
    return EditorPageWrapper(
      child: PageWrapper(
        child: Column(
          spacing: 30.h,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Header(),
            const Expanded(child: Body()),
            const Footer(),
          ],
        ),
      ),
    );
  }
}
