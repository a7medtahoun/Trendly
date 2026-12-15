import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:trendly/core/network/api_endpoint.dart';

class DioHelper{
 static Dio? dio;
static void initDio(){
  dio ??= Dio(
    BaseOptions(
      baseUrl: ApiEndpoint.baseUrl,
    )
   );
   dio!.interceptors.add(PrettyDioLogger());
}



static Future getDate(String endPoint , Map <String,dynamic>query) async{
try{
 Response response=await dio!.get(endPoint,queryParameters: query);
  return response;
}catch(e){
  log(e.toString());
}


}


}