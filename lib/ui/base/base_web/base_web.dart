import 'package:flutter/material.dart';
import 'package:field_go_api/ui/base/base_web/helper/drawer.dart';
import 'package:field_go_api/ui/base/base_web/helper/header_web.dart';
import 'package:field_go_api/ui/utils/theme/app_color.dart';

class BaseWeb extends StatefulWidget {
  final Widget body;
  final Color color;
  final double verticalPadding;
  final double horizontalPadding;

  const BaseWeb({
    super.key,
    required this.body,
    this.color = AppColor.clrWhite,
    this.verticalPadding = 0.0,
    this.horizontalPadding = 0.0
  });

  @override
  State<BaseWeb> createState() => _BaseWebState();
}

class _BaseWebState extends State<BaseWeb> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(duration: const Duration(milliseconds: 600), vsync: this);

    _scaleAnimation = Tween<double>(
      begin: 0.5,
      end: 1
    ).animate(_controller);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade300,
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          spacing: 20,
          children: [
            DrawerWeb(),
            Expanded(
              child: Column(
                spacing: 10,
                children: [
                  HeaderWeb(),
                  Expanded(
                    child: ScaleTransition(
                      scale: _scaleAnimation,
                      child: Container(
                        width: double.infinity,
                        clipBehavior: Clip.antiAlias,
                        padding: EdgeInsets.symmetric(horizontal: widget.horizontalPadding, vertical: widget.verticalPadding),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                          color: widget.color
                        ),
                        child: widget.body,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}