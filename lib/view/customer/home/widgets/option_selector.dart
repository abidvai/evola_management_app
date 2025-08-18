import 'package:evola/constants/app_colors.dart';
import 'package:evola/widgets/heart_beat_animation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OptionSelector extends StatefulWidget {
  final String image;
  final String name;
  final VoidCallback onClick;
  final bool selected;

  const OptionSelector({
    super.key,
    required this.image,
    required this.name,
    required this.onClick,
    required this.selected,
  });

  @override
  State<OptionSelector> createState() => _OptionSelectorState();
}

class _OptionSelectorState extends State<OptionSelector> {
  @override
  Widget build(BuildContext context) {
    final icon = Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Image.asset(
          'assets/images/${widget.image}.png',
          width: 60.w,
          height: 60.w,
        ),
        Text(
          widget.name,
          style: TextStyle(
            color: AppColors.textSecondary,
            fontSize: 13.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );

    return Container(
      width: 100.w,
      height: 84.w,
      color: Colors.transparent,
      child: Column(
        children: [
          HeartBeatAnimation(
            selected: false,
            selectedChild: icon,
            unselectedChild: icon,
            duration: Duration(milliseconds: 224),
            scale: 0.8,
            onChange: () {
              widget.onClick.call();
            },
          ),
          Spacer(),
          AnimatedContainer(
            duration: Duration(milliseconds: 224),
            width: widget.selected ? 100.w : 0,
            height: 2.w,
            decoration: BoxDecoration(
              color: AppColors.textSecondary,
              borderRadius: BorderRadius.circular(4.r),
            ),
          ),
        ],
      ),
    );
  }
}
