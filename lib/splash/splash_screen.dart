import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:trendly/core/app_colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
void initState() {
  super.initState();

  Future.delayed(const Duration(seconds: 4), () {
    if (!mounted) return;
    context.go('/home');
  });
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      body: SafeArea(
        child: Center(
          child: Image.asset("assets/images/trendly_splash.gif"),
        ),
      ),
    );
  }
}
