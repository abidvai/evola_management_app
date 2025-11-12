import 'dart:io';
import 'package:dotted_border/dotted_border.dart';
import 'package:evola/view/provider/my_services/controller/service_creation_controller.dart';
import 'package:evola/view/provider/my_services/controller/service_editing_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:http/http.dart' as http;
import '../../../constants/app_colors.dart';
import '../../../widgets/primary_button.dart';
import '../../../utils.dart' as utils;
import '../../provider/home/model/provider_service_model.dart';
import 'model/sevice_create_request_model.dart';

class EditService extends StatefulWidget {
  final ProviderServiceModel serviceModel;

  const EditService({super.key, required this.serviceModel});

  @override
  State<EditService> createState() => _EditServiceState();
}

class _EditServiceState extends State<EditService> {
  ServiceEditingController serviceEditingController = Get.put(
    ServiceEditingController(),
  );
  ServiceCreationController serviceCreationController = Get.put(
    ServiceCreationController(),
  );

  late TextEditingController titleController;
  late TextEditingController descriptionController;
  late TextEditingController priceTagController;
  late String fromTimeController;
  late String toTimeController;
  File? newCoverPhoto;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController(text: widget.serviceModel.title);
    descriptionController = TextEditingController(
      text: widget.serviceModel.description,
    );
    priceTagController = TextEditingController(
      text: widget.serviceModel.price ?? '',
    );
    fromTimeController = widget.serviceModel.timeFrom ?? '';
    toTimeController = widget.serviceModel.timeTo ?? '';
  }

  Future<void> _pickImage() async {
    final image = await utils.pickImageFromGallery(context: context, limit: 1);
    if (image == null) return;

    setState(() {
      newCoverPhoto = File(image[0].path);
    });
  }

  Widget _timeSelectorWidget({
    required String label,
    required String value,
    required void Function(String) onSelected,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16.sp),
        ),
        SizedBox(height: 6.h),
        GestureDetector(
          onTap: () async {
            final time = await showTimePicker(
              context: context,
              initialTime: TimeOfDay.now(),
            );
            if (time != null) {
              onSelected(time.format(context));
            }
          },
          child: Container(
            width: (1.sw - 40.w - 12.w) / 2,
            height: 48.h,
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.border),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Row(
              children: [
                SvgPicture.asset(
                  'assets/icons/clock.svg',
                  width: 20.w,
                  color: AppColors.primary,
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Text(
                    value.isEmpty ? 'Select time' : value,
                    style: TextStyle(fontSize: 14.sp),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Service")),
      backgroundColor: AppColors.surface,
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            Text(
              "Service Title",
              style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16.sp),
            ),
            SizedBox(height: 6.h),
            TextField(
              controller: titleController,
              decoration: InputDecoration(
                hintText: "Enter service title",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.r),
                ),
              ),
            ),
            SizedBox(height: 24.h),

            // Description
            Text(
              "Description",
              style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16.sp),
            ),
            SizedBox(height: 6.h),
            TextField(
              controller: descriptionController,
              minLines: 4,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: "Enter description",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.r),
                ),
              ),
            ),
            SizedBox(height: 24.h),

            // Time
            Row(
              children: [
                _timeSelectorWidget(
                  label: "From Time",
                  value: fromTimeController,
                  onSelected: (t) => setState(() => fromTimeController = t),
                ),
                SizedBox(width: 12.w),
                _timeSelectorWidget(
                  label: "To Time",
                  value: toTimeController,
                  onSelected: (t) => setState(() => toTimeController = t),
                ),
              ],
            ),
            SizedBox(height: 24.h),

            // Price
            Text(
              "Price",
              style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16.sp),
            ),
            SizedBox(height: 6.h),
            TextField(
              controller: priceTagController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: '00.00',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.r),
                ),
              ),
            ),
            SizedBox(height: 24.h),

            // Cover photo
            Text(
              "Cover Photo",
              style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w600),
            ),
            SizedBox(height: 8.h),
            GestureDetector(
              onTap: _pickImage,
              child: DottedBorder(
                options: RoundedRectDottedBorderOptions(
                  color: AppColors.primary.withOpacity(0.5),
                  dashPattern: [6, 3],
                  radius: Radius.circular(10.r),
                  strokeWidth: 1,
                ),
                child: Container(
                  width: double.infinity,
                  height: 180.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: newCoverPhoto != null
                      ? Image.file(newCoverPhoto!, fit: BoxFit.cover)
                      : (widget.serviceModel.coverPhoto?.isNotEmpty ?? false)
                      ? Image.network(
                          widget.serviceModel.coverPhoto!,
                          fit: BoxFit.cover,
                        )
                      : Center(
                          child: Text(
                            "Tap to add cover photo",
                            style: TextStyle(color: Colors.grey),
                          ),
                        ),
                ),
              ),
            ),

            SizedBox(height: 36.h),

            PrimaryButton(
              text: "Save",
              loading: isLoading,
              onTap: () async {
                File fileToSend;

                if (newCoverPhoto != null) {
                  fileToSend = newCoverPhoto!;
                } else if ((widget.serviceModel.coverPhoto?.isNotEmpty ??
                    false)) {
                  // Convert network image to temp File
                  final response = await http.get(
                    Uri.parse(widget.serviceModel.coverPhoto!),
                  );
                  final bytes = response.bodyBytes;
                  final tempDir = Directory.systemTemp;
                  fileToSend = File('${tempDir.path}/temp_cover.jpg');
                  await fileToSend.writeAsBytes(bytes);
                } else {
                  // // Fallback: no image selected, show error or pick default
                  // utils.showSnackBar('Please select a cover photo');
                  return;
                }

                final request = ServiceCreateRequest(
                  category: widget.serviceModel.category?.id ?? 0,
                  title: titleController.text,
                  description: descriptionController.text,
                  location: widget.serviceModel.location ?? '',
                  placeId: widget.serviceModel.placeId ?? '0',
                  latitude: widget.serviceModel.latitude.toString(),
                  longitude: widget.serviceModel.longitude.toString(),
                  timeFrom: fromTimeController,
                  timeTo: toTimeController,
                  price: priceTagController.text,
                  coverPhoto: fileToSend,
                  portfolioPhotos:
                      widget.serviceModel.portfolioPhotos
                          ?.whereType<File>()
                          .toList() ??
                      [],
                );

                await serviceEditingController.editService(
                  request,
                  widget.serviceModel.id ?? 0,
                );
              },
            ),
            SizedBox(height: 100.h),
          ],
        ),
      ),
    );
  }
}
