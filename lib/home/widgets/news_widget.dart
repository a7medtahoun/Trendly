import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trendly/core/app_style.dart';
import 'package:trendly/core/widgets/height_space.dart';
import 'package:cached_network_image/cached_network_image.dart';

class NewsWidget extends StatelessWidget {
  const NewsWidget({
    super.key,
    required this.imageUrl,
    this.title,
    this.author,
    this.date,
  });
  final String imageUrl;
  final String? title;
  final String? author;
  final String? date;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width:200.w,
                  child: Text(
                    title ?? "Apple Unveils Revolutionary AI Features ",
                    maxLines: 2,
                    style: AppStyle.appContent,
                  ),
                ),
                HeightSpace(height: 12),
                Text("${author ?? "Not available" } . $date", style: AppStyle.appContentFont),
              ],
            ),
          ),
          // WidthSpace(width: 5),
          SizedBox(
            height: 100.h,
            width: 120.w,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16.r),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16.r),
                child: CachedNetworkImage(
                  imageUrl: imageUrl,
                  width: double.infinity,
                  height: 200.h,
                  fit: BoxFit.cover, // تملى المساحة من غير ما تتمط
                  progressIndicatorBuilder: (context, url, downloadProgress) =>
                      Container(
                        color: Colors.grey.shade200,
                        alignment: Alignment.center,
                        child: CircularProgressIndicator(
                          value: downloadProgress.progress,
                          color: Colors.black,
                          strokeWidth: 2,
                        ),
                      ),
                  errorWidget: (context, url, error) => Container(
                    color: Colors.grey.shade200,
                    alignment: Alignment.center,
                    child: Icon(
                      Icons.image_not_supported_outlined,
                      color: Colors.grey,
                      size: 40.sp,
                    ),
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
