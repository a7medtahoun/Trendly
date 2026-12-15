import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:trendly/core/app_colors.dart';
import 'package:trendly/core/app_style.dart';
import 'package:trendly/core/constant/app_const.dart';
import 'package:trendly/core/widgets/action_custom.dart';
import 'package:trendly/core/widgets/height_space.dart';
import 'package:trendly/home/services/app_services.dart';
import 'package:trendly/home/widgets/category_widget.dart';
import 'package:trendly/home/widgets/news_widget.dart';
import 'package:trendly/home/widgets/topheadline.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       resizeToAvoidBottomInset: false,
      backgroundColor: AppColors.bgColor,
      appBar: AppBar(
        leading: IconButton(onPressed:(){
          if(context.locale.languageCode== "en"){
            context.setLocale(Locale("ar"));
          }else{
            context.setLocale(Locale("en"));
          }
          AppConst.lang= context.locale.languageCode;
        } , icon: Icon(Icons.language)),
        backgroundColor: AppColors.appbarColor,
        toolbarHeight: 100.h,
        title: Text("Explore".tr(), style: AppStyle.titleForAppBar),
        actions: [ActionCustom()],
      ),
      body: FutureBuilder(
        future: AppServices.getDataForHome(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator(color: Colors.black),
            );
          }
          final articles = snapshot.data?.articles ?? [];

          if (articles.isEmpty) {
            return Center(child: Text("NoRueslt".tr()));
          }
          return Column(
            children: [
              HeightSpace(height: 16),
              SizedBox(
                height: 32.h,
                child: Padding(
                  padding: EdgeInsetsDirectional.only(start: 32.w),
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    children: [
                      CategoryWidget(
                        categoryName: "travel".tr(),
                        onPressed: () {
                        GoRouter.of(context).push('/search', extra:"travel".tr());
                        },
                      ),
                      CategoryWidget(
                        categoryName: "technology".tr(),
                        onPressed: () {
                          GoRouter.of(context).push('/search', extra:"technology".tr());
                        },
                      ),
                      CategoryWidget(
                        categoryName: "business".tr(),
                        onPressed: () {
                          GoRouter.of(context).push('/search', extra:"business".tr());
                        },
                      ),
                      CategoryWidget(
                        categoryName: "entertainment".tr(),
                        onPressed: () {
                          GoRouter.of(context).push('/search', extra:"entertainment".tr());
                        },

                      ),
                    ],
                  ),
                ),
              ),
              HeightSpace(height: 24),
              Topheadline(
                imageUrl: articles.first.urlToImage ?? '',
                title: articles.first.title ?? '',
                author: articles.first.author ?? '',
                date:  articles.first.publishedAt?.split('T').first ?? '',
              ),
              HeightSpace(height: 40),
              Expanded(
                child: ListView.separated(
                  itemCount: articles.length - 1,
                  separatorBuilder: (context, index) => HeightSpace(height: 29),
                  itemBuilder: (context, index) {
                    final article = articles[index + 1];
                    return NewsWidget(
                      imageUrl: article.urlToImage ?? '',
                      title: article.title ?? '',
                      author: article.author ?? '',
                      date: article.publishedAt?.split('T').first ?? '',
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
