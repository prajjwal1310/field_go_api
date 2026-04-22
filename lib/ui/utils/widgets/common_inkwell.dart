import 'package:flutter/material.dart';

class CommonInkWell extends StatelessWidget {
  final VoidCallback onTap;
  final Widget child;

  const CommonInkWell({
    super.key,
    required this.onTap,
    required this.child
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: child,
    );
  }
}