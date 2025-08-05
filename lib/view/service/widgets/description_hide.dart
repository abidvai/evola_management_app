import 'package:evola/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DescriptionHidden extends StatefulWidget {
  final String description;
  const DescriptionHidden({super.key, required this.description});

  @override
  State<DescriptionHidden> createState() => _DescriptionHiddenState();
}

class _DescriptionHiddenState extends State<DescriptionHidden> {
  String shortText = '';
  bool hidden = true;

  @override
  void initState() {
    super.initState();

    if (widget.description.length > 160) {
      shortText = widget.description.substring(1, 160);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Text(
            hidden ? shortText + '...' : widget.description,
            style: TextStyle(
              color: AppColors.text,
              fontSize: 14.sp,
              height: 1.6,
            ),
          ),
          if (hidden)
            GestureDetector(
              onTap: () {
                setState(() {
                  hidden = false;
                });
              },
              child: Container(
                width: double.infinity,
                height: 100.h,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColors.surface.withOpacity(0),
                      AppColors.surface,
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}