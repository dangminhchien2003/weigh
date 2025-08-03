import 'package:app_flutter/Controller/Login/SplashController.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

class Splash extends StatelessWidget {
  const Splash({super.key});
  @override
  Widget build(BuildContext context) {
    Future.delayed(const Duration(seconds: 5), () {
      // Get.to(() => const Onbroading());
      final controller = Get.put(SplashController());
    });
    return Scaffold(
      body: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              const Color(0xFF0089FF),
              const Color(0xFF289CDD),
              const Color(0xFF5CCCFF),
            ],
            stops: [-0.1908, 0.9109, 1.2397],
            transform: const GradientRotation(115 * 3.1415926535897932 / 180),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset('assets/icons/logo.svg'),
            Lottie.asset('assets/json/loading.json')
          ],
        ),
      ),
    );
  }
}
