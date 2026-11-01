import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:papyrusphotobox/core/constants/assets.dart';

class SearchField extends StatefulWidget {
  const SearchField({super.key});

  @override
  State<SearchField> createState() => _SearchFieldState();
}

class _SearchFieldState extends State<SearchField> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(10).h,
      borderSide: BorderSide(
        color: const Color(0xffdcdcdc).withValues(alpha: .3),
        width: 1.5.h,
      ),
    );

    return TextField(
      style: TextStyle(
        color: const Color(0xFF757575),
        fontSize: 16.h,
        fontWeight: FontWeight.w400,
      ),
      decoration: InputDecoration(
        icon: SvgPicture.asset(
          SvgAssets.search,
          width: 20.h,
          height: 20.h,
        ),
        hintText: 'Search ...',
        contentPadding: EdgeInsets.zero,
        maintainHintHeight: true,
        constraints: const BoxConstraints.tightFor(),
        border: border,
      ),
    );
  }
}
