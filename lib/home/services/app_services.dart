import 'dart:developer';

import 'package:trendly/core/constant/app_const.dart';
import 'package:trendly/core/network/api_endpoint.dart';
import 'package:trendly/core/network/dio_helper.dart';
import 'package:trendly/home/model/data_model.dart';

class AppServices {
  static Future<dynamic> getDataForHome() async {
    try {
      final response = await DioHelper.getDate(ApiEndpoint.topHeadlines, {
        "country": "us",
        "apiKey": AppConst.apiKey,
      });

      DataModel dataModel = DataModel.fromJson(response.data);
      return dataModel;
    } catch (e) {
      log(e.toString());
    }
  }
}
