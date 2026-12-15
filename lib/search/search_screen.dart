import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:trendly/core/app_colors.dart';
import 'package:trendly/core/app_style.dart';
import 'package:trendly/core/widgets/height_space.dart';
import 'package:trendly/home/widgets/news_widget.dart';

import 'package:trendly/search/services/search_screen_services.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key, required this.query});
  final String query;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      appBar: AppBar(
         backgroundColor: AppColors.bgColor,
        title: Text("Search results".tr(),style: AppStyle.titleForAppBar,),
      ),
        body: FutureBuilder(
        future: SearchScreenServices.getDataForsearch(query),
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
              Expanded(
                child: ListView.separated(
                  itemCount: articles.length,
                  separatorBuilder: (context, index) => HeightSpace(height: 29),
                  itemBuilder: (context, index) {
                    final article = articles[index];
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