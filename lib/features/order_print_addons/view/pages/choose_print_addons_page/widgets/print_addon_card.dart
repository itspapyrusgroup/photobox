import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/widgets/my_card.dart';
import 'package:papyrusphotobox/core/widgets/themed_button.dart';

class PrintAddonCard extends StatelessWidget {
  const PrintAddonCard({
    super.key,
    required this.name,
    this.description,
    this.isAdded,
    this.onActionPressed,
  });

  final String name;
  final String? description;
  final bool? isAdded;
  final void Function(bool newIsAdded)? onActionPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 556.h,
      height: 214.h,
      child: MyCard(
        padding: const EdgeInsets.all(50).h,
        child: Row(
          spacing: 15.h,
          children: [
            Expanded(
              child: Column(
                spacing: 10.h,
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    name,
                    maxLines: 1,
                    style: TextStyle(
                      color: MyColors.lightWisteria,
                      fontSize: 28.h,
                      fontWeight: FontWeight.w600,
                      height: 1.2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (description != null)
                    Text(
                      description!,
                      maxLines: 3,
                      style: TextStyle(
                        color: MyColors.jumbo,
                        fontSize: 18.h,
                        fontWeight: FontWeight.w300,
                        height: 1.2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                ],
              ),
            ),
            if (onActionPressed != null)
              if (isAdded == false)
                ThemedButton.primary(
                  onPressed: () => onActionPressed?.call(true),
                  title: '+ Add',
                )
              else
                ThemedButton.secondary(
                  onPressed: () => onActionPressed?.call(false),
                  title: '- Remove',
                ),
          ],
        ),
      ),
    );
  }
}
