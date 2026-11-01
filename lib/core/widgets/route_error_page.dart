import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:papyrusphotobox/core/routes/app_paths.dart';
import 'package:papyrusphotobox/core/widgets/page_wrapper.dart';
import 'package:papyrusphotobox/core/widgets/pressable.dart';

class RouteErrorPage extends StatelessWidget {
  const RouteErrorPage({
    super.key,
    this.state,
  });

  final GoRouterState? state;

  @override
  Widget build(BuildContext context) {
    debugPrint(state?.error.toString());

    return PageWrapper(
      child: Column(
        spacing: 30.h,
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Page Not Found',
            style: TextStyle(fontSize: 48.h),
          ),
          Pressable(
            onTap: () => context.go(AppPaths.customerHome.path),
            child: const Text('Go back to Home'),
          ),
        ],
      ),
    );
  }
}
