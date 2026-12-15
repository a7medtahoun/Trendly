import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:trendly/app/my_app.dart';
import 'package:trendly/core/constant/app_const.dart';
import 'package:trendly/core/network/dio_helper.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  DioHelper.initDio();
  runApp(
    EasyLocalization(
      supportedLocales: [Locale('en'), Locale('ar')],
      fallbackLocale: Locale('en'),
      startLocale: Locale(AppConst.lang),
      path: 'assets/translations',
      child: MyApp(),
    ),
  );
}
