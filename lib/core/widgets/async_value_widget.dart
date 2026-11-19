import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/failure/failure.dart';
import 'package:papyrusphotobox/core/widgets/inline_progress_indicator.dart';

/// Helps reduce repetitive code by providing default [loading] and [error] prop
/// for [AsyncValue], so you only need to assign the [data] prop.
///
/// [refreshAction] shows a refresh button if it is not null and [value] is error.
class AsyncValueWidget<T> extends StatelessWidget {
  const AsyncValueWidget({
    super.key,
    required this.value,
    required this.refreshAction,
    required this.data,
    this.error,
    this.loading,
    this.skipLoadingOnRefresh = false,
  });

  final AsyncValue<T> value;
  final void Function()? refreshAction;
  final Widget Function(T data) data;
  final Widget Function(
    Object error,
    StackTrace stackTrace,
    Widget defaultWidget,
  )? error;
  final Widget Function(Widget defaultWidget)? loading;
  final bool skipLoadingOnRefresh;

  @override
  Widget build(BuildContext context) {
    return value.when(
      data: data,
      error: (error, stackTrace) {
        if (this.error == null) {
          return _buildDefaultErrorWidget(error);
        }

        return this.error!(
          error,
          stackTrace,
          _buildDefaultErrorWidget(error),
        );
      },
      loading: () {
        if (this.loading == null) {
          return _buildDefaultLoadingWidget();
        }

        return this.loading!(_buildDefaultLoadingWidget());
      },
      skipLoadingOnRefresh: skipLoadingOnRefresh,
    );
  }

  Widget _buildDefaultLoadingWidget() {
    return const InlineProgressIndicator();
  }

  Widget _buildDefaultErrorWidget(Object error) {
    final (title, message, icon) = switch (error) {
      NetworkFailure() => (
          'Connection problem',
          'We could not connect to the service. Check your connection and try again.',
          Icons.wifi_off_rounded,
        ),
      ServerFailure() => (
          'Service temporarily unavailable',
          'Please wait a moment, then try again.',
          Icons.cloud_off_rounded,
        ),
      ParsingFailure() => (
          'Unable to load information',
          'Something went wrong while loading this information. Please try again.',
          Icons.sync_problem_rounded,
        ),
      AppFailure() => (
          'Something went wrong',
          'Please try again. If the problem continues, contact support.',
          Icons.error_outline_rounded,
        ),
      _ => (
          'Something went wrong',
          'Please try again. If the problem continues, contact support.',
          Icons.error_outline_rounded,
        ),
    };

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520),
        child: Container(
          margin: EdgeInsets.all(16.h),
          padding: EdgeInsets.symmetric(horizontal: 28.h, vertical: 26.h),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.94),
            borderRadius: BorderRadius.circular(24.h),
            boxShadow: [
              BoxShadow(
                color: MyColors.mineSharft.withValues(alpha: 0.08),
                blurRadius: 28.h,
                offset: Offset(0, 10.h),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 62.h,
                height: 62.h,
                decoration: BoxDecoration(
                  color: MyColors.turquoiseBlue.withValues(alpha: 0.13),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: MyColors.turquoiseBlue, size: 32.h),
              ),
              SizedBox(height: 16.h),
              Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: MyColors.mineSharft,
                  fontSize: 22.h,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                message,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: MyColors.jumbo,
                  fontSize: 16.h,
                  height: 1.4,
                ),
              ),
              if (refreshAction != null) ...[
                SizedBox(height: 20.h),
                FilledButton.icon(
                  onPressed: value.isRefreshing ? null : refreshAction,
                  icon: value.isRefreshing
                      ? SizedBox.square(
                          dimension: 18.h,
                          child: const CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(Icons.refresh_rounded),
                  label: Text(value.isRefreshing ? 'TRYING AGAIN' : 'TRY AGAIN'),
                  style: FilledButton.styleFrom(
                    backgroundColor: MyColors.lightWisteria,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(
                      horizontal: 24.h,
                      vertical: 14.h,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14.h),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
