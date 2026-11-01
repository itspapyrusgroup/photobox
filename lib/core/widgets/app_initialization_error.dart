import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppInitializationError extends StatelessWidget {
  const AppInitializationError({
    super.key,
    required this.error,
    required this.onRetry,
  });

  final Exception error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Column(
            spacing: 20.h,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Error: ${error.toString()}'),
              ElevatedButton(
                onPressed: onRetry,
                child: const Text('Retry'),
              ),
              ElevatedButton(
                onPressed: () async {
                  final sharedPref = await SharedPreferences.getInstance();
                  final isCleared = await sharedPref.clear();
                  if (isCleared) {
                    onRetry();
                  }
                },
                child: const Text('Clear Data & Retry'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
