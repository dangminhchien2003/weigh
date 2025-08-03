import 'package:app_flutter/Controller/DashboardController.dart';
import 'package:app_flutter/Global/Constant.dart';
import 'package:app_flutter/Router/AppPage.dart';
import 'package:app_flutter/Services/Auth.dart';
import 'package:app_flutter/View/Account/ChangePassword.dart';
import 'package:app_flutter/View/Account/ForgotPassword.dart';
import 'package:app_flutter/View/Account/SentOTP.dart';
import 'package:app_flutter/View/Home/Home.dart';
import 'package:app_flutter/View/Login/Login.dart';
import 'package:app_flutter/View/Value/Values.dart';
import 'package:app_flutter/View/WeighingSlip/WeighingSlip.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(DashboardController());
    return Obx(() => controller.isLoading.value
        ? Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          )
        : Scaffold(
            key: controller.scaffoldKey,
            drawer: CustomDrawer(
              avatar: controller.avatar.value,
              fullName: controller.fullName.value,
              email: controller.email,
            ),
            appBar: AppBar(
              backgroundColor: Colors.blue,
              automaticallyImplyLeading: false,
              title: GestureDetector(
                onTap: () {
                  controller.scaffoldKey.currentState?.openDrawer();
                },
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(1),
                      decoration: BoxDecoration(
                          color: Colors.white, shape: BoxShape.circle),
                      child: ClipOval(
                        child: Image.network(
                          Constant.BASE_URL_IMAGE + controller.avatar.value,
                          height: 38,
                          width: 38,
                          fit: BoxFit.cover,
                          errorBuilder: (BuildContext context, Object exception,
                              StackTrace? stackTrace) {
                            return Container(
                              height: 38,
                              width: 38,
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle, color: Colors.grey),
                            );
                          },
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 6,
                    ),
                    Flexible(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Chào mừng',
                            style: TextStyle(
                                fontSize: 9,
                                fontWeight: FontWeight.w500,
                                color: Colors.white),
                          ),
                          SizedBox(
                            height: 4,
                          ),
                          Text(
                            controller.fullName.value,
                            style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: Colors.white),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
              actions: [
                IconButton(
                  icon: const Icon(Icons.notifications_rounded),
                  tooltip: 'notification',
                  color: Colors.white,
                  onPressed: () {
                    Get.toNamed(Routes.notification);
                  },
                )
              ],
            ),
            body: Obx(() {
              switch (controller.currentPageIndex.value) {
                case 0:
                  return const Home();
                case 1:
                  return WeighingSlip();
                case 2:
                  return ChangePassword();
                case 3:
                  return const ForgotPassword();
                case 4:
                  return const SentOTP();
                default:
                  return const Home();
              }
            }),
            bottomNavigationBar: Obx(() => BottomNavigationBar(
                  items: <BottomNavigationBarItem>[
                    BottomNavigationBarItem(
                      icon: SvgPicture.asset(
                        'assets/icons/home.svg',
                        colorFilter: controller.currentPageIndex.value == 0
                            ? ColorFilter.mode(
                                Color.fromRGBO(45, 116, 255, 1),
                                BlendMode.srcIn,
                              )
                            : null,
                      ),
                      label: 'Tổng quan',
                    ),
                    BottomNavigationBarItem(
                      icon: SvgPicture.asset(
                        'assets/icons/dollar.svg',
                        colorFilter: controller.currentPageIndex.value == 1
                            ? ColorFilter.mode(
                                Color.fromRGBO(45, 116, 255, 1),
                                BlendMode.srcIn,
                              )
                            : null,
                      ),
                      label: 'Giá tiền',
                    ),
                    BottomNavigationBarItem(
                      icon: SvgPicture.asset(
                        'assets/icons/chart.svg',
                        colorFilter: controller.currentPageIndex.value == 2
                            ? ColorFilter.mode(
                                Color.fromRGBO(45, 116, 255, 1),
                                BlendMode.srcIn,
                              )
                            : null,
                      ),
                      label: 'Giá tương lai',
                    ),
                    BottomNavigationBarItem(
                      icon: SvgPicture.asset(
                        'assets/icons/dollar-circle-list-svgrepo-com.svg',
                        colorFilter: controller.currentPageIndex.value == 3
                            ? ColorFilter.mode(
                                Color.fromRGBO(45, 116, 255, 1),
                                BlendMode.srcIn,
                              )
                            : null,
                      ),
                      label: 'Giá chỉnh sửa',
                    ),
                    BottomNavigationBarItem(
                      icon: SvgPicture.asset(
                        'assets/icons/crown.svg',
                        colorFilter: controller.currentPageIndex.value == 4
                            ? ColorFilter.mode(
                                Color.fromRGBO(45, 116, 255, 1),
                                BlendMode.srcIn,
                              )
                            : null,
                      ),
                      label: 'NCC',
                    ),
                  ],
                  currentIndex: controller.currentPageIndex.value,
                  selectedItemColor: Color.fromRGBO(45, 116, 255, 1),
                  type: BottomNavigationBarType.fixed,
                  onTap: (value) => controller.changePage(value),
                )),
          ));
  }
}

class CustomDrawer extends StatelessWidget {
  CustomDrawer(
      {super.key,
      required this.avatar,
      required this.fullName,
      required this.email});

  String avatar;
  String fullName;
  String email;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
            topRight: Radius.circular(25), bottomRight: Radius.circular(25)),
      ),
      backgroundColor: Colors.white,
      child: Column(
        children: <Widget>[
          UserAccountsDrawerHeader(
            margin: EdgeInsets.only(bottom: 40, left: 5),
            decoration: BoxDecoration(
              color: Colors.white,
            ),
            accountName: Text(
              fullName,
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w600,
                fontSize: 24,
              ),
            ),
            accountEmail: Text(
              email,
              style: TextStyle(
                color: Color.fromRGBO(119, 126, 144, 1),
                fontWeight: FontWeight.w400,
                fontSize: 16,
              ),
            ),
            currentAccountPicture: CircleAvatar(
              backgroundImage: NetworkImage(Constant.BASE_URL_IMAGE + avatar),
            ),
          ),
          Expanded(
              child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'account'.tr.toUpperCase(),
                    style: TextStyle(
                      color: Color.fromRGBO(146, 154, 169, 1),
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                  SizedBox(
                    height: 8,
                  ),
                  _item(
                    svg: 'assets/icons/profile_icon.svg',
                    title: 'Cá nhân',
                    onTap: () {
                      Get.back();
                      Get.toNamed(Routes.account);
                    },
                  ),
                  SizedBox(
                    height: 6,
                  ),
                  _item(
                    svg: 'assets/icons/sericuty_icon.svg',
                    title: 'Đổi mật khẩu',
                    onTap: () {
                      Get.back();
                      Get.toNamed(Routes.changepassword);
                    },
                  ),
                  SizedBox(
                    height: 12,
                  ),
                  Text(
                    'Cài đặt'.toUpperCase(),
                    style: TextStyle(
                      color: Color.fromRGBO(146, 154, 169, 1),
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                  SizedBox(
                    height: 8,
                  ),
                  _item(
                    svg: 'assets/icons/language_icon.svg',
                    title: 'Ngôn ngữ',
                    onTap: () {
                      Get.back();
                      Get.toNamed(Routes.setting);
                    },
                  ),
                ],
              ),
            ),
          )),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Image.asset(
              'assets/images/avic.png',
              width: 100,
            ),
          ),
          Padding(
            padding: EdgeInsets.all(20),
            child: _item(
              svg: 'assets/icons/logout_icon.svg',
              title: 'Đăng xuất',
              isLogout: true,
              onTap: () {
                Auth.backLogin(true);
                Get.back();
              },
            ),
          ),
        ],
      ),
    );
  }

  _item(
      {required String title,
      required String svg,
      required GestureTapCallback onTap,
      bool isLogout = false}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
            color: isLogout
                ? Color.fromRGBO(248, 80, 80, 0.1)
                : Color.fromRGBO(249, 250, 251, 1),
            borderRadius: BorderRadius.circular(8)),
        child: Row(
          children: [
            SvgPicture.asset(
              svg,
            ),
            SizedBox(
              width: 12,
            ),
            Expanded(
                child: Text(
              title,
              style: TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                  color: isLogout ? Color.fromRGBO(248, 80, 80, 1) : null),
              overflow: TextOverflow.ellipsis,
            )),
            SizedBox(
              width: 10,
            ),
            if (!isLogout)
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 16,
                color: Color.fromRGBO(146, 154, 169, 1),
              )
          ],
        ),
      ),
    );
  }
}
