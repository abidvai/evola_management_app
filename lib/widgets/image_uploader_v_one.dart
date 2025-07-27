import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:evola/constants/app_colors.dart';
import 'package:evola/utils.dart' as utils;

class ImageUploaderVOne extends StatefulWidget {
  final double height;
  final String defaultImage;
  final ImageProvider? currentImage;
  final bool enable;
  final bool loading;
  final bool showGradientBorder;
  final void Function(Uint8List)? onImageSelected;

  const ImageUploaderVOne({
    super.key,
    this.enable = true,
    required this.defaultImage,
    this.currentImage,
    this.onImageSelected,
    this.height = 84,
    this.loading = false,
    this.showGradientBorder = false,
  });

  @override
  State<ImageUploaderVOne> createState() => _ImageUploaderVOneState();
}

class _ImageUploaderVOneState extends State<ImageUploaderVOne> {
  Uint8List? image;

  void selectImage(ImageSource source) async {
    Uint8List? img = await utils.pickSingleImage(
      context: context,
      source: source,
      crop: false,
    );

    if (img != null) {
      setState(() {
        image = img;
      });

      widget.onImageSelected?.call(img);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      width: widget.height,
      child: Stack(
        children: [
          GestureDetector(
            onTap: () {
              if (image != null || widget.currentImage != null) {
                if (image != null) {
                  utils.openImageViewer(
                    context: context,
                    images: [MemoryImage(image!)],
                  );
                } else {
                  utils.openImageViewer(
                    context: context,
                    images: [widget.currentImage!],
                  );
                }
              } else {
                if (widget.enable) {
                  utils.showImagePickerOptions(context, selectImage);
                }
              }
            },
            child: Container(
              width: double.infinity,
              height: double.infinity,
              decoration: BoxDecoration(
                color: widget.showGradientBorder ? null : AppColors.containerBg,
                borderRadius: BorderRadius.all(
                  Radius.circular(widget.height / 2),
                ),
                gradient: widget.showGradientBorder
                    ? LinearGradient(
                        colors: [
                          const Color.fromARGB(255, 129, 76, 252),
                          const Color.fromARGB(255, 246, 148, 255),
                          const Color.fromARGB(255, 245, 132, 67),
                          AppColors.primary,
                        ],
                        begin: Alignment.topRight,
                        end: Alignment.bottomLeft,
                      )
                    : null,
              ),
              child: image == null && widget.currentImage == null
                  ? Center(
                      child: ClipRRect(
                        borderRadius: BorderRadius.all(
                          Radius.circular(widget.height / 2),
                        ),
                        child: SvgPicture.asset(
                          widget.defaultImage,
                          width: widget.height * 0.8,
                          height: widget.height * 0.8,
                          fit: BoxFit.cover,
                          color: AppColors.textDeemed,
                        ),
                      ),
                    )
                  : Center(
                      child: ClipRRect(
                        borderRadius: BorderRadius.all(
                          Radius.circular(
                            (widget.showGradientBorder
                                    ? widget.height * 0.9
                                    : widget.height) /
                                2,
                          ),
                        ),
                        child: Image(
                          width: widget.showGradientBorder
                              ? widget.height * 0.9
                              : widget.height,
                          height: widget.showGradientBorder
                              ? widget.height * 0.9
                              : widget.height,
                          fit: BoxFit.cover,
                          image: image != null
                              ? MemoryImage(image!)
                              : widget.currentImage!,
                          color: image == null && widget.currentImage == null
                              ? Theme.of(context).colorScheme.tertiary
                              : null,
                        ),
                      ),
                    ),
            ),
          ),
          if (widget.loading)
            Container(
              width: double.infinity,
              height: double.infinity,
              decoration: BoxDecoration(
                color: Theme.of(
                  context,
                ).colorScheme.secondary.withValues(alpha: .3),
                borderRadius: BorderRadius.all(
                  Radius.circular(widget.height / 2),
                ),
              ),
              child: Center(
                child: SizedBox(
                  width: widget.height / 3.5,
                  height: widget.height / 3.5,
                  child: CircularProgressIndicator(
                    color: Theme.of(context).colorScheme.surface,
                    strokeWidth: 2,
                  ),
                ),
              ),
            ),
          if (widget.enable)
            Align(
              alignment: const Alignment(0.95, 0.9),
              child: GestureDetector(
                onTap: () {
                  if (!widget.loading) {
                    utils.showImagePickerOptions(context, selectImage);
                  }
                },
                child: Container(
                  width: widget.height * .24,
                  height: widget.height * .24,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.all(
                      Radius.circular(widget.height * .08),
                    ),
                  ),
                  child: Center(
                    child: SvgPicture.string(
                      '<svg version="1.0" xmlns="http://www.w3.org/2000/svg" width="64.000000pt" height="64.000000pt" viewBox="0 0 64.000000 64.000000" preserveAspectRatio="xMidYMid meet"><g transform="translate(0.000000,64.000000) scale(0.100000,-0.100000)" fill="#000000" stroke="none"> <path d="M472 605 l-37 -34 68 -68 68 -68 34 37 c46 50 45 78 -5 128 -50 50-78 51 -128 5z"/><path d="M214 348 l-180 -183 -18 -78 c-10 -43 -16 -81 -13 -84 3 -3 41 3 84 13 l78 18 183 180 182 181 -68 68 -68 67 -180 -182z"/></g></svg>',
                      color: AppColors.surface,
                      width: widget.height * .12,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
