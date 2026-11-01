import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/assets.dart';
import 'package:papyrusphotobox/core/widgets/inline_progress_indicator.dart';
import 'package:papyrusphotobox/core/widgets/page_wrapper.dart';

class AppInitializationPending extends StatefulWidget {
  const AppInitializationPending({super.key});

  @override
  State<AppInitializationPending> createState() =>
      _AppInitializationPendingState();
}

class _AppInitializationPendingState extends State<AppInitializationPending> {
  bool showProgressIndicator = false;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await Future.delayed(const Duration(milliseconds: 2400));
      if (mounted) {
        setState(() => showProgressIndicator = true);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: PageWrapper(
        padding: const EdgeInsets.all(30).h,
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                ImageAssets.papyrusLogoWide,
                height: 120.h,
              ),
              AnimatedSize(
                duration: const Duration(milliseconds: 800),
                curve: Curves.easeInOut,
                alignment: Alignment.bottomCenter,
                child: SizedBox(
                  width: 100.h,
                  height: showProgressIndicator ? (100 + 50).h : 0.h,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 50).h,
                    child: InlineProgressIndicator(size: 100.h),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
