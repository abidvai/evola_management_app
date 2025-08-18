import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:evola/constants/app_colors.dart';
import 'package:flutter_svg/flutter_svg.dart';

class InputFieldVOne extends StatefulWidget {
  final String hintText;
  final TextEditingController controller;
  final bool isPasswordField;
  final String? error;
  final String? title;
  final bool optional;
  final int? minLines;
  final int? maxLines;
  final Color? borderColor;
  final bool? isDense;
  final InputBorder? border;

  const InputFieldVOne({
    super.key,
    required this.hintText,
    required this.controller,
    this.isPasswordField = false,
    this.optional = false,
    this.borderColor,
    this.border,
    this.title,
    this.isDense,
    this.error,
    this.minLines,
    this.maxLines = 1,
  });

  @override
  State<InputFieldVOne> createState() => _InputFieldVOneState();
}

class _InputFieldVOneState extends State<InputFieldVOne> {
  final FocusNode _focusNode = FocusNode();
  final TextEditingController _controller = TextEditingController();

  bool _hasFocus = false;
  @override
  void initState() {
    super.initState();

    setState(() {
      _obscureText = widget.isPasswordField;
    });

    _focusNode.addListener(() {
      setState(() {
        _hasFocus = _focusNode.hasFocus;
      });
    });
  }

  late final _border =
      widget.border ??
      OutlineInputBorder(
        // gapPadding: 2,
        borderSide: BorderSide(
          color: widget.borderColor ?? AppColors.border,
          width: 1,
        ),
        borderRadius: BorderRadius.circular(12.r),
      );

  @override
  void dispose() {
    _focusNode.dispose();
    _controller.dispose();
    super.dispose();
  }

  bool _obscureText = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.title != null)
          Padding(
            padding: EdgeInsets.only(bottom: 8.h),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  widget.title!,
                  style: TextStyle(
                    color: Color(0xff4A4A4A),
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                if (widget.optional)
                  Text(
                    ' (Optional)',
                    style: TextStyle(
                      color: AppColors.hintText,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
              ],
            ),
          ),
        Stack(
          alignment: Alignment.topRight,
          children: [
            TextField(
              cursorColor: AppColors.primary,
              obscureText: _obscureText,
              focusNode: _focusNode,
              controller: widget.controller,
              minLines: widget.minLines,
              maxLines: widget.maxLines,
              decoration: InputDecoration(
                isDense: true,
                alignLabelWithHint: true,
                errorText: widget.error,

                errorBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Theme.of(context).colorScheme.error,
                    width: 1,
                  ),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 16,
                ),
                hintText: _hasFocus ? '' : widget.hintText,
                border: _border,
                focusedBorder: OutlineInputBorder(
                  // gapPadding: 2,
                  borderSide: BorderSide(color: AppColors.primary, width: 2),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                hintStyle: TextStyle(
                  color: AppColors.deselected,
                  fontSize: 14.sp,
                ),
                labelText: widget.hintText,
                floatingLabelBehavior: FloatingLabelBehavior.never,
                enabledBorder: _border,
                labelStyle: TextStyle(
                  color: AppColors.deselected,
                  fontSize: 16.sp,
                ),
              ),
              style: TextStyle(color: AppColors.text, fontSize: 16),
            ),
            if (widget.isPasswordField)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: IconButton(
                  onPressed: () {
                    setState(() {
                      _obscureText = !_obscureText;
                    });
                  },
                  icon: SvgPicture.asset(
                    'assets/icons/eye${_obscureText ? '_hidden' : ''}.svg',
                    width: 20.w,
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
