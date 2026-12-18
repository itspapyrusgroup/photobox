import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:papyrusphotobox/core/constants/studio_colors.dart';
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

  Widget _buildArrow() {
    return Container(width: 28.h, height: 2.h, color: StudioColors.muted);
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
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 10).h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(100),
        color: isActive ? StudioColors.ink : Colors.transparent,
        border: isActive ? null : Border.all(color: StudioColors.muted),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: isActive ? StudioColors.paper : StudioColors.inkSoft,
          fontSize: 18.h,
          fontWeight: isActive ? FontWeight.w800 : FontWeight.w600,
        ),
      ),
    );
  }
}
