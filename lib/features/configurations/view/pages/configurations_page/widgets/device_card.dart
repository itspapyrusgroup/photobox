import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/widgets/themed_button.dart';

class DeviceCard extends StatelessWidget {
  const DeviceCard({
    super.key,
    required this.name,
    required this.isUsed,
    required this.onConnectPressed,
    required this.onDisconnectPressed,
  });

  final String name;
  final bool isUsed;
  final VoidCallback onConnectPressed;
  final VoidCallback onDisconnectPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 15.h,
      children: [
        Expanded(
          child: Text(
            name,
            style: TextStyle(
              color: MyColors.mineSharft,
              fontWeight: FontWeight.w500,
              fontSize: 18.h,
            ),
          ),
        ),
        SizedBox(
          width: 200.h,
          child: isUsed
              ? ThemedButton.secondary(
                  onPressed: onDisconnectPressed,
                  title: 'UNUSE',
                )
              : ThemedButton.primary(
                  onPressed: onConnectPressed,
                  title: 'USE',
                ),
        ),
      ],
    );
  }
}
