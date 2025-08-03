import 'dart:isolate';
import 'package:app_flutter/View/Account/ChangePassword.dart';
import 'package:app_flutter/View/Account/ForgotPassword.dart';
import 'package:app_flutter/View/Account/SentOTP.dart';
import 'package:app_flutter/View/Dashboard.dart';
import 'package:app_flutter/View/Home/Home.dart';
import 'package:app_flutter/View/Login/Login.dart';
import 'package:app_flutter/View/Login/Onbroading.dart';
import 'package:app_flutter/View/Login/splash.dart';
import 'package:app_flutter/View/Value/Values.dart';
import 'package:app_flutter/View/WeighingSlip/WeighingSlip.dart';
import 'package:app_flutter/View/WeighingSlipDetail/WeighingSlipDetail.dart';
import 'package:get/get.dart';

part 'AppRoute.dart';

class AppPages {
  AppPages._();

  static const initial = Routes.dashboard;
  static const splash = Routes.splash;

  static final routes = [
    GetPage(
      name: Routes.splash,
      page: () => const Splash(),
    ),
    GetPage(
      name: Routes.onbroading,
      page: () => const Onbroading(),
    ),
    GetPage(
      name: Routes.dashboard,
      page: () => const Home(),
      // participatesInRootNavigator: true,
      // children: [
      //
      // ],
    ),
    GetPage(
      name: Routes.login,
      page: () => const Login(),
    ),
    GetPage(
      name: Routes.forgotPassword,
      page: () => const ForgotPassword(),
    ),
    GetPage(
      name: Routes.sentotp,
      page: () => const SentOTP(),
    ),
    GetPage(
      name: Routes.changepassword,
      page: () => const ChangePassword(),
    ),
    GetPage(
      name: Routes.dashboard,
      page: () => const Dashboard(),
    ),
    GetPage(
      name: Routes.value,
      page: () => const Values(),
    ),
    GetPage(
      name: Routes.weighingslip,
      page: () => const WeighingSlip(),
    ),
    GetPage(
      name: Routes.weighingslipdetail,
      page: () => const Weighingslipdetail(),
    ),
  ];
}
