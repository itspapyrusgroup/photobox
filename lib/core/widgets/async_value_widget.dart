import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/failure/failure.dart';
import 'package:papyrusphotobox/core/widgets/error_message.dart';
import 'package:papyrusphotobox/core/widgets/inline_progress_indicator.dart';
import 'package:papyrusphotobox/core/widgets/refresh_button.dart';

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
    return Center(
      child: Column(
        spacing: 15.h,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (error is Failure)
            // TODO: Show different UI for each failure type
            switch (error) {
              AppFailure() => ErrorMessage(message: error.message),
              ParsingFailure() => ErrorMessage(
                  message: '[ParsingFailure] ${error.message}',
                ),
              NetworkFailure() => ErrorMessage(
                  message: '[NetworkFailure] ${error.message}',
                ),
              ServerFailure() => ErrorMessage(
                  message: '[ServerFailure] ${error.message}',
                ),
            }
          else
            ErrorMessage(message: error.toString()),
          if (refreshAction != null)
            RefreshButton(
              refreshAction: refreshAction!,
              isRefreshing: value.isRefreshing,
            ),
        ],
      ),
    );
  }
}
