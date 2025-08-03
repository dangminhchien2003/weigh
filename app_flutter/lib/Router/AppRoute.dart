part of 'AppPage.dart';

abstract class Routes {
  static const dashboard = _Paths.dashboard;
  static const home = _Paths.home;
  static const splash = _Paths.splash;
  static const onbroading = _Paths.onbroading;
  static const login = _Paths.login;
  static const forgotPassword = _Paths.forgotpassword;
  static const sentotp = _Paths.sentotp;
  static const changepassword = _Paths.changepassword;
  static const value = _Paths.value;
  static const weighingslip = _Paths.weighingslip;
  static const transmitterDetail = _Paths.transmitterDetail;
  static const weighingslipdetail = _Paths.weighingslipdetail;
  static const gateWayDetail = _Paths.gateWayDetail;
  static const teamDetail = _Paths.teamDetail;
  static const personnelDetail = _Paths.personnelDetail;
  static const account = _Paths.account;
  static const setting = _Paths.setting;

  static const notification = _Paths.notification;
  // static const profile = _Paths.home + _Paths.profile;
  Routes._();
}

abstract class _Paths {
  _Paths._();
  static const dashboard = '/';
  static const home = '/home';
  static const splash = '/splash';
  static const onbroading = '/onbroading';
  static const login = '/login';
  static const forgotpassword = '/forgotPassword';
  static const sentotp = '/sentotp';
  static const changepassword = '/changepassword';
  static const value = '/value';
  static const weighingslip = '/weighingslip';
  static const weighingslipdetail = '/weighingslipdetail';
  static const transmitterDetail = '/transmitterDetail';
  static const gateWayDetail = '/gateWayDetail';
  static const teamDetail = '/teamDetail';
  static const personnelDetail = '/personnelDetail';
  static const account = '/account';
  static const setting = '/setting';
  static const notification = '/notification';
}
