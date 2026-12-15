import 'dart:developer';

import 'package:trendly/core/constant/app_const.dart';
import 'package:trendly/core/network/api_endpoint.dart';
import 'package:trendly/core/network/dio_helper.dart';
import 'package:trendly/home/model/data_model.dart';

class SearchScreenServices {


 static Future<dynamic> getDataForsearch(String query ) async {
    try {
      final response = await DioHelper.getDate(ApiEndpoint.everything, {
        "apiKey": AppConst.apiKey,
        "q":query
      });

      DataModel dataModel = DataModel.fromJson(response.data);
      return dataModel;
    } catch (e) {
      log(e.toString());
    }
  }



}