import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/widgets/editor_header.dart';
import 'package:papyrusphotobox/core/widgets/page_wrapper.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_layout_page/widgets/body.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_layout_page/widgets/footer.dart';
import 'package:papyrusphotobox/features/editing/view/widget/editor_page_wrapper.dart';
import 'package:papyrusphotobox/features/editing/viewmodel/editing_viewmodel.dart';

class ChooseLayoutPage extends ConsumerStatefulWidget {
  const ChooseLayoutPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ChooseLayoutPageState();
}

class _ChooseLayoutPageState extends ConsumerState<ChooseLayoutPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(editingViewmodelProvider.notifier).startLayoutsListener();
    });
  }

  @override
  Widget build(BuildContext context) {
    return EditorPageWrapper(
      child: PageWrapper(
        padding: const EdgeInsets.all(30).h,
        child: Column(
          spacing: 30.h,
          children: [
            const EditorHeader(),
            const Expanded(child: Body()),
            const Footer(),
          ],
        ),
      ),
    );
  }
}
