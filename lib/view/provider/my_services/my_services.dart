import 'package:evola/constants/app_colors.dart';
import 'package:evola/routes.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MyServicesScreen extends StatefulWidget {
  const MyServicesScreen({super.key});

  @override
  State<MyServicesScreen> createState() => _MyServicesScreenState();
}

class _MyServicesScreenState extends State<MyServicesScreen> {
  final _header = SafeArea(
    bottom: false,
    child: Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              myRoutes.pop();
            },
            child: Container(
              width: 40.w,
              height: 40.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.border,
              ),
              child: Center(
                child: Icon(
                  Icons.arrow_back_ios_rounded,
                  size: 16.w,
                  color: AppColors.text,
                ),
              ),
            ),
          ),
          Spacer(flex: 1),
          Text(
            'My Services',
            style: TextStyle(
              color: AppColors.text,
              fontSize: 24.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          Spacer(flex: 2),
        ],
      ),
    ),
  );

  List<String> _options = ['Active', 'Suspended'];
  String _selectedOption = 'Active';

  Widget _optionSelectorWidget() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Row(
        spacing: 12.w,
        children: _options.map((item) {
          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedOption = item;
              });
            },
            child: AnimatedContainer(
              duration: Duration(milliseconds: 272),
              padding: EdgeInsets.symmetric(vertical: 8.w, horizontal: 16.w),
              decoration: BoxDecoration(
                color: _selectedOption == item
                    ? AppColors.primary
                    : AppColors.border,
                borderRadius: BorderRadius.circular(24.r),
              ),
              child: Text(
                item,
                style: TextStyle(
                  color: _selectedOption == item
                      ? AppColors.surface
                      : AppColors.text,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  int _selectedIndex = -1;

  List<MyServiceModel> _services = [
    MyServiceModel(
      image: 'assets/images/temp/service_4.png',
      name: 'Wedding photography services in LA',
      price: 150,
    ),
    MyServiceModel(
      image: 'assets/images/temp/service_3.png',
      name: 'Destination wedding location',
      price: 2550,
    ),
    MyServiceModel(
      image: 'assets/images/temp/service_6.png',
      name: 'Catering services for wedding and party',
      price: 699,
    ),
    MyServiceModel(
      image: 'assets/images/temp/service_4.png',
      name: 'Wedding photography services in LA',
      price: 150,
    ),
    MyServiceModel(
      image: 'assets/images/temp/service_3.png',
      name: 'Destination wedding location',
      price: 2550,
    ),
    MyServiceModel(
      image: 'assets/images/temp/service_6.png',
      name: 'Catering services for wedding and party',
      price: 699,
    ),
    MyServiceModel(
      image: 'assets/images/temp/service_4.png',
      name: 'Wedding photography services in LA',
      price: 150,
    ),
    MyServiceModel(
      image: 'assets/images/temp/service_3.png',
      name: 'Destination wedding location',
      price: 2550,
    ),
    MyServiceModel(
      image: 'assets/images/temp/service_6.png',
      name: 'Catering services for wedding and party',
      price: 699,
    ),
  ];

  Widget _serviceWidget(MyServiceModel model, int index) {
    return GestureDetector(
      onTap: () {
        if (_selectedIndex == index) {
          setState(() {
            _selectedIndex = -1;
          });
        } else {
          setState(() {
            _selectedIndex = index;
          });
        }
      },
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(12.w),
        margin: EdgeInsets.only(bottom: 18.h, left: 20.w, right: 20.w),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(12.r),
          boxShadow: [
            BoxShadow(
              color: Color(0xff242424).withValues(alpha: 0.1),
              blurRadius: 20.w,
            ),
          ],
        ),
        child: Column(
          children: [
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10.r),
                  child: Image.asset(
                    model.image,
                    width: 96.w,
                    height: 72.w,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Container(
                    width: double.infinity,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          model.name,
                          style: TextStyle(
                            color: AppColors.text,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: 12.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '\$${model.price}',
                              style: TextStyle(
                                color: AppColors.text,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              'Since 10 Mar 25',
                              style: TextStyle(
                                color: AppColors.hintText,
                                fontSize: 13.sp,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            if (_selectedIndex == index)
              Container(
                margin: EdgeInsets.only(top: 18.h),
                child: Row(
                  children: [
                    Expanded(
                      child: PrimaryButton(
                        text: 'Delete',
                        height: 36.h,
                        borderRadius: BorderRadius.circular(10.r),
                        backgroundColor: Color(0xffFFE6E6),
                        textStyle: TextStyle(
                          color: Color(0xff580303),
                          fontSize: 14.sp,
                        ),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: PrimaryButton(
                        text: 'Edit',
                        height: 36.h,
                        borderRadius: BorderRadius.circular(10.r),
                        backgroundColor: Color(0xffF9F4FF),
                        textStyle: TextStyle(
                          color: Color(0xff3C0E77),
                          fontSize: 14.sp,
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: AppColors.surface,
        child: Column(
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                height: double.infinity,
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      _header,
                      SizedBox(height: 18.h),
                      _optionSelectorWidget(),
                      SizedBox(height: 36.h),
                      ..._services.asMap().entries.map((entry) {
                        final item = entry.value;
                        final index = entry.key;

                        return _serviceWidget(item, index);
                      }).toList(),
                      SizedBox(height: 72.h),
                    ],
                  ),
                ),
              ),
            ),
            SafeArea(
              top: false,
              child: GestureDetector(
                onTap: () {
                  myRoutes.push(CustomRouts.createService);
                },
                child: Container(
                  width: double.infinity,
                  height: 56.h,
                  margin: EdgeInsets.only(top: 20.w, left: 20.w, right: 20.w),
                  decoration: BoxDecoration(
                    color: Color(0xffF9F4FF),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.add, size: 24.w, color: Color(0xff3C0E77)),
                        SizedBox(width: 8.w),
                        Text(
                          'Create New Services',
                          style: TextStyle(
                            color: Color(0xff3C0E77),
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MyServiceModel {
  final String image;
  final String name;
  final int price;

  const MyServiceModel({
    required this.image,
    required this.name,
    required this.price,
  });
}
