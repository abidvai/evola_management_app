import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:evola/constants/app_colors.dart';

class TabOptions extends StatefulWidget {
  final double width;
  final double height;
  final List<String> children;
  final Color primaryColor;
  final Color backgroundColor;
  final int selectedChild;
  final void Function(int)? onTap;
  final BorderRadius? borderRadius;
  final double padding;

  const TabOptions({
    super.key,
    required this.width,
    required this.children,
    this.borderRadius,
    this.padding = 6,
    this.height = 36,
    this.primaryColor = Colors.blue,
    this.backgroundColor = Colors.white,
    this.selectedChild = 0,
    this.onTap,
  });

  @override
  State<TabOptions> createState() => _TabOptionsState();
}

class _TabOptionsState extends State<TabOptions>
    with SingleTickerProviderStateMixin {
  late int childrenLength;
  late double childrenWidth;

  late AnimationController _controller;
  late Animation<double> _animation;

  late int selectedChild;
  @override
  void initState() {
    super.initState();

    childrenLength = widget.children.length;
    childrenWidth = widget.width / childrenLength;
    selectedChild = widget.selectedChild;

    _controller = AnimationController(
      duration: const Duration(milliseconds: 320),
      vsync: this,
    );

    _animation = Tween(
      begin: 0.0,
      end: childrenWidth * selectedChild,
    ).animate(_controller);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _changeTab(int targetChild) {
    if (targetChild == selectedChild) {
      return;
    }

    _controller.reset();
    _animation = Tween(
      begin: childrenWidth * selectedChild,
      end: childrenWidth * targetChild,
    ).animate(_controller);

    _controller.forward();

    setState(() {
      selectedChild = targetChild;
    });

    widget.onTap?.call(selectedChild);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.width + widget.padding * 2,
      height: widget.height + widget.padding * 2,
      padding: EdgeInsets.all(widget.padding),
      decoration: BoxDecoration(
        color: widget.backgroundColor,
        borderRadius: widget.borderRadius ?? BorderRadius.circular(8),
      ),
      child: Stack(
        children: [
          AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return Transform(
                alignment: Alignment.centerLeft,
                transform: Matrix4.identity()..translate(_animation.value),
                child: Container(
                  width: childrenWidth,
                  height: widget.height,
                  decoration: BoxDecoration(
                    color: widget.primaryColor,
                    borderRadius:
                        widget.borderRadius ?? BorderRadius.circular(8),
                  ),
                ),
              );
            },
          ),
          Row(
            children: widget.children.asMap().entries.map((entry) {
              final item = entry.value;
              final index = entry.key;

              return GestureDetector(
                onTap: () {
                  _changeTab(index);
                },
                child: Container(
                  height: widget.height,
                  width: childrenWidth,
                  color: Colors.transparent,
                  child: Center(
                    child: Text(
                      item,
                      style: TextStyle(
                        color: index == selectedChild
                            ? AppColors.surface
                            : AppColors.textDeemed,
                        fontSize: 14.sp,
                        fontWeight: index == selectedChild
                            ? FontWeight.w500
                            : FontWeight.w400,
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
