import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/features/editing/viewmodel/editing_viewmodel.dart';

class EditorStepper extends ConsumerStatefulWidget {
  const EditorStepper({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _EditorStepperState();
}

class _EditorStepperState extends ConsumerState<EditorStepper> {
  String _path = '';

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final path =
          GoRouterState.of(context).uri.path.split('/').lastOrNull ?? '';

      // Reduce unnecessary rebuilds
      if (_path != path) {
        setState(() => _path = path);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final steps = ref
        .watch(getEditingPageSequenceProvider)
        .where((e) => e.enabled)
        .map((e) => {'text': e.pageName, 'path': e.path})
        .toList();

    final List<Widget> children = [];

    for (int i = 0; i < steps.length; i++) {
      // Page name
      children.add(
        _ActiveIndicator(
          text: steps[i]['text'] as String,
          isActive: (steps[i]['path'] as String).contains(_path),
        ),
      );

      // Add arrow after each indicator except the last one
      if (i < steps.length - 1) {
        children.add(_buildArrow());
      }
    }

    return Row(spacing: 20.h, children: children);
  }

  Icon _buildArrow() {
    return Icon(
      Icons.arrow_forward_ios_rounded,
      color: MyColors.mineSharft.withValues(alpha: .4),
      size: 20.h,
    );
  }
}

class _ActiveIndicator extends StatelessWidget {
  const _ActiveIndicator({
    required this.text,
    required this.isActive,
  });

  final String text;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: isActive
          ? const EdgeInsets.symmetric(horizontal: 30, vertical: 10).h
          : null,
      decoration: isActive
          ? BoxDecoration(
              borderRadius: BorderRadius.circular(100).h,
              color: MyColors.oldLavender.withValues(alpha: .2),
            )
          : null,
      child: Text(
        text,
        style: TextStyle(
          color: isActive
              ? MyColors.mineSharft
              : MyColors.mineSharft.withValues(alpha: .4),
          fontSize: 18.h,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
