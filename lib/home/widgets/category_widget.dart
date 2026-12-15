
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trendly/core/app_colors.dart';
import 'package:trendly/core/app_style.dart';

class CategoryWidget extends StatelessWidget {
  const CategoryWidget({super.key, required this.categoryName, required this.onPressed});
  final String categoryName;
  final void Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: 14.w),
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
          side: BorderSide(color: AppColors.appbarColor),
          overlayColor: AppColors.categoryOverlayColor,
        ),
        onPressed: onPressed,
        child: Text(
          categoryName ,
          style: AppStyle.categoryContent,
        ),
      ),
    );
  }
}
