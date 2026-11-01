import 'package:flutter/material.dart';

/// A widget that initializes the application by managing blocking and
/// non-blocking asynchronous tasks and rendering appropriate UI states.
///
/// - **Blocking Future** ([future]): A critical task that must
///   complete successfully before the app can continue.
/// - **Non-blocking Future** ([silentFuture]): A task that runs
///   in the background without affecting initialization success.
///
/// The widget transitions between loading, success, and error states
/// based on the execution status of [future].
class AppInitializer extends StatefulWidget {
  /// A function that returns a future that must complete successfully for initialization.
  ///
  /// If this is `null`, the success UI ([onSuccess]) is displayed immediately.
  final Future<void> Function()? future;

  /// A function that returns a future to be executed in the background during initialization.
  ///
  /// This future does not affect the success or failure of the initialization
  /// process, and its errors are silently logged or ignored.
  final Future<void> Function()? silentFuture;

  /// A builder function for the UI displayed while [future] is being executed.
  final Widget Function(BuildContext context) onLoading;

  /// A builder function for the UI displayed when the [future] fails.
  ///
  /// - **error**: The exception encountered during initialization.
  /// - **onRetry**: A callback to retry initialization.
  final Widget Function(
    BuildContext context,
    Exception error,
    VoidCallback onRetry,
  ) onError;

  /// A builder function for the UI displayed after [future] completes successfully.
  final Widget Function(BuildContext context) onSuccess;

  /// Constructs an [AppInitializer] widget.
  ///
  /// - [onLoading], [onError], and [onSuccess] are required.
  const AppInitializer({
    super.key,
    this.future,
    this.silentFuture,
    required this.onLoading,
    required this.onError,
    required this.onSuccess,
  });

  @override
  State<AppInitializer> createState() => _AppInitializerState();
}

class _AppInitializerState extends State<AppInitializer> {
  /// The future representing the overall initialization process.
  Future<void>? _initializationFuture;

  @override
  void initState() {
    super.initState();
    _initializationFuture = _initializeApp();
  }

  /// Initializes the application by executing both blocking and non-blocking futures.
  ///
  /// - **Blocking Future** ([future]): This is awaited, and any errors are thrown.
  /// - **Silent Future** ([silentFuture]): This is executed in the background,
  ///   and its errors are logged or ignored.
  Future<void> _initializeApp() async {
    // Start non-blocking future in the background
    _runSilentFuture();

    // If no blocking future is provided, initialization is complete
    if (widget.future == null) return;

    // Await blocking future and handle errors
    try {
      await widget.future!();
    } catch (e) {
      throw e is Exception ? e : Exception('An unknown error occurred.');
    }
  }

  /// Executes silent future asynchronously and logs any errors.
  ///
  /// Silent future is a non-blocking task that runs in the background without
  /// affecting the initialization process.
  void _runSilentFuture() {
    if (widget.silentFuture == null) return;

    widget.silentFuture!().catchError((e) {
      // Log silent future errors (can be replaced with actual logging)
      debugPrint('Silent future error: $e');
    });
  }

  /// Retries the initialization process by re-executing the [_initializeApp] method.
  void _retryInitialization() {
    setState(() {
      _initializationFuture = _initializeApp();
    });
  }

  @override
  Widget build(BuildContext context) {
    // If no blocking future is provided, show the success UI immediately
    if (widget.future == null) {
      return widget.onSuccess(context);
    }

    // Use FutureBuilder to manage the state of the initialization future
    return FutureBuilder<void>(
      future: _initializationFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          // Show loading UI while initialization is in progress
          return widget.onLoading(context);
        } else if (snapshot.hasError) {
          // Show error UI if initialization fails
          final error = snapshot.error;
          return widget.onError(
            context,
            error is Exception
                ? error
                : Exception('An unknown error occurred.'),
            _retryInitialization,
          );
        } else {
          // Show success UI when initialization completes successfully
          return widget.onSuccess(context);
        }
      },
    );
  }
}
