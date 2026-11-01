import 'package:flutter/material.dart';

class FooterWith2Children extends StatelessWidget {
  const FooterWith2Children({
    super.key,
    required this.leftChild,
    required this.rightChild,
  });

  final Widget leftChild;
  final Widget rightChild;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        leftChild,
        rightChild,
      ],
    );
  }
}
