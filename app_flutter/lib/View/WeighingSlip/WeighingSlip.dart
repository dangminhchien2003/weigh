import 'package:app_flutter/Controller/Login/LoginController.dart';
import 'package:app_flutter/Controller/WeighingSlip/WeighingSlipController.dart';
import 'package:app_flutter/Global/ColorHex.dart';
import 'package:app_flutter/Router/AppPage.dart';
import 'package:app_flutter/View/WeighingSlipDetail/WeighingSlipDetail.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class WeighingSlip extends StatelessWidget {
  const WeighingSlip({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(Weighingslipcontroller());
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(
            Icons.arrow_back_ios_outlined,
            color: Colors.white,
          ),
        ),
        title: Text(
          'Phiếu cân',
          style: TextStyle(
              color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
      body: Container(
        color: Color.fromARGB(255, 230, 230, 250),
        child: Obx(
          () => Column(
            children: [
              Container(
                color: Colors.white,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.only(left: 20, top: 10, bottom: 10),
                  child: Row(
                    children: [
                      Visibility(
                          visible: controller.isOTP.value, child: Container()),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.symmetric(
                              horizontal: 12, vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: Text(
                          'Tất cả',
                          style: TextStyle(fontSize: 14),
                        ),
                      ),
                      SizedBox(
                        width: 10,
                      ),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          padding:
                              EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: Text('Phiếu nhập'),
                      ),
                      SizedBox(
                        width: 10,
                      ),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          padding:
                              EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: Text('Phiếu xuất'),
                      ),
                      SizedBox(
                        width: 10,
                      ),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          padding:
                              EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: Text('Dịch vụ'),
                      ),
                      SizedBox(
                        width: 10,
                      ),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          padding:
                              EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: Text('Chuyển kho'),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Container(
                height: 50,
                width: 370,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: Color.fromRGBO(228, 230, 236, 1)),
                ),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Nhập từ khóa tìm kiếm...',
                    hintStyle:
                        TextStyle(color: Color.fromRGBO(189, 189, 189, 1)),
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    border: InputBorder.none,
                    prefixIcon: Padding(
                      padding: EdgeInsets.all(12),
                      child: SvgPicture.asset(
                        'assets/icons/search.svg',
                        fit: BoxFit.cover,
                      ),
                    ),
                    suffixIcon: InkWell(
                      onTap: () {},
                      child: Padding(
                        padding: EdgeInsets.all(8),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Color.fromARGB(255, 230, 230, 250),
                            shape: BoxShape.circle, // Tạo nền hình tròn
                          ),
                          padding: EdgeInsets.all(8),
                          child: SvgPicture.asset(
                            'assets/icons/filter.svg',
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                ),
                padding: EdgeInsets.all(20),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'TỔNG PHIỂU CÂN:',
                          style: TextStyle(color: Colors.black54),
                        ),
                        Text(
                          "${controller.WeighingSlipList.length}",
                          style: TextStyle(color: Colors.blue),
                        )
                      ],
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'TỔNG LƯỢNG HÀNG TƯƠI (TẤN):',
                          style: TextStyle(color: Colors.black54),
                        ),
                        Text(
                          '5.000',
                          style: TextStyle(color: Colors.blue),
                        ),
                      ],
                    )
                  ],
                ),
              ),
              Expanded(
                child: Obx(
                  () => controller.WeighingSlipList.isEmpty
                      ? Center(
                          child: CircularProgressIndicator(),
                        )
                      : Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.0),
                          child: Container(
                            width: Get.width,
                            child: ListView.builder(
                              itemCount: controller.WeighingSlipList.length,
                              // physics: const AlwaysScrollableScrollPhysics(),
                              physics: BouncingScrollPhysics(),

                              // itemCount: controller.WeighingSlipList.length,
                              itemBuilder: (context, index) {
                                return PriceCard(
                                  controller: controller,

                                  index: index, // Truyền index
                                );
                              },
                            ),
                          ),
                        ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

Widget _buildDetailRow(String title, String value, Color valueColor,
    {TextSpan? highlight}) {
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: 1, vertical: 5),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: TextStyle(color: Colors.black, fontSize: 13)),
        highlight != null
            ? RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: value,
                      style: TextStyle(color: valueColor, fontSize: 13),
                    ),
                    highlight, // Phần có màu khác
                  ],
                ),
              )
            : Text(value, style: TextStyle(color: valueColor, fontSize: 13)),
      ],
    ),
  );
}

class PriceCard extends StatelessWidget {
  final Weighingslipcontroller controller; // Nhận controller từ cha
  final int index;
  PriceCard({required this.controller, required this.index, super.key});
  // PriceCard({super.key});

  // Tạo một biến isExpanded riêng cho mỗi card
  final RxBool isExpanded = false.obs;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 1),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header: Mã phiếu và trạng thái
            Container(
              padding: const EdgeInsets.only(top: 5.0, bottom: 12.0),
              decoration: const BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: Colors.grey,
                    width: 0.5,
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    controller.WeighingSlipList[index].code ?? '---',
                    style: TextStyle(
                        fontSize: 16,
                        color: Colors.blue,
                        fontWeight: FontWeight.bold),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10.0),
                    decoration: BoxDecoration(
                      color: getBackgroundColor(
                          controller.WeighingSlipList[index].status ?? 2),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: getBorderColor(
                            controller.WeighingSlipList[index].status ?? 2),
                        width: 0.5,
                      ),
                    ),
                    child: Text(
                      changetextstatus(
                          "${controller.WeighingSlipList[index].status}"),
                      style: TextStyle(
                        color: gettextColor(
                            controller.WeighingSlipList[index].status ?? 2),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Phần thông tin chi tiết
            Container(
              decoration: const BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: Colors.grey,
                    width: 0.5,
                  ),
                ),
              ),
              child: Column(
                children: [
                  _buildDetailRow(
                    'Xác nhận sản lượng:',
                    changetextstate(
                        "${controller.WeighingSlipList[index].state}"),
                    gettextColorstate(
                        controller.WeighingSlipList[index].state ?? 2),
                  ),
                  _buildDetailRow(
                      'Loại cân:',
                      getTypeScale(
                          controller.WeighingSlipList[index].scalesType ?? 1),
                      Colors.black),
                  _buildDetailRow(
                    'Từ:',
                    "${controller.WeighingSlipList[index].fromUu?.name ?? '--'} - ",
                    Colors.black,
                    highlight: TextSpan(
                      text:
                          "${controller.WeighingSlipList[index].batchsUu?.shipUu?.code ?? '--'}",
                      style: TextStyle(color: Colors.blue),
                    ),
                  ),
                  _buildDetailRow(
                    'Đến:',
                    "${controller.WeighingSlipList[index].toUu?.name ?? '--'} - ",
                    Colors.black,
                    highlight: TextSpan(
                      text:
                          "${controller.WeighingSlipList[index].batchsUu?.shipOutUu?.code ?? '--'}",
                      style: TextStyle(color: Colors.blue),
                    ),
                  ),
                  _buildDetailRow(
                      'KL hàng (Tấn):',
                      '${controller.WeighingSlipList[index].weightTotal}',
                      Colors.black),

                  // Phần "Xem thêm" nếu isExpanded = true
                  Obx(() {
                    if (isExpanded.value) {
                      return Column(
                        children: [
                          _buildDetailRow(
                              'KL 1 (Tấn):',
                              '${controller.WeighingSlipList[index].weigth1}',
                              Colors.black),
                          _buildDetailRow(
                              'KL 2 (Tấn):',
                              '${controller.WeighingSlipList[index].weigth2}',
                              Colors.black),
                          _buildDetailRow(
                              'Loại hàng:',
                              "${controller.WeighingSlipList[index].productTypeUu?.name ?? '**'}",
                              Colors.black),
                          _buildDetailRow(
                            'Cảng bốc dỡ:',
                            "${controller.WeighingSlipList[index].port ?? '**'}",
                            Colors.black,
                          ),
                          _buildDetailRow(
                              'Quy cách:',
                              "${controller.WeighingSlipList[index].specificationsUu?.name ?? '--'}",
                              Colors.black),
                          _buildDetailRow(
                              'Phân loại:', 'Không sàng', Colors.black),
                        ],
                      );
                    } else {
                      return const SizedBox.shrink();
                    }
                  }),
                ],
              ),
            ),

            // Nút "Xem thêm" hoặc "Thu gọn"
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () {
                    isExpanded.value = !isExpanded.value;
                  },
                  child: Obx(() => Text(
                        isExpanded.value ? 'Thu gọn <' : 'Xem thêm >',
                        style:
                            const TextStyle(fontSize: 12, color: Colors.grey),
                      )),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10.0),
                  child: Row(
                    children: [
                      SvgPicture.asset(
                        'assets/icons/play.svg',
                        width: 30,
                        height: 30,
                      ),
                      const SizedBox(width: 12.0),
                      SvgPicture.asset(
                        'assets/icons/edit.svg',
                        width: 25,
                        height: 25,
                      ),
                      const SizedBox(width: 12.0),
                      GestureDetector(
                        child: SvgPicture.asset(
                          'assets/icons/eye.svg',
                          width: 25,
                          height: 25,
                        ),
                        onTap: () {
                          Get.toNamed(
                            '${Routes.weighingslipdetail}?uuid=${controller.WeighingSlipList[index].uuid}',
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String changetextstatus(String status) {
    Map<String, String> namestatus = {
      '2': 'Đang cân',
      '3': 'Tạm dừng',
      '4': 'Đã cân',
      '5': 'Đã KCS',
      '6': 'Chốt kế toán',
    };
    return namestatus[status] ?? "--";
  }

  String changetextstate(String status) {
    Map<String, String> namestatus = {
      '0': 'Chưa duyệt',
      '1': 'QLKH duyệt lại',
      '2': 'QLKH đã duyệt',
      '3': 'KTK duyệt lại',
      '4': 'KTK đã duyệt',
      '5': 'Kết thúc',
    };
    return namestatus[status] ?? "--";
  }

  String changetexttyeweighing(String status) {
    Map<String, String> namestatus = {
      '1': 'Đang cân',
      '2': 'Tạm dừng',
      '3': 'Đã cân (chưa KCS)',
      '4': 'Đã KCS',
      '5': 'Chốt kế toán',
    };
    return namestatus[status] ?? "--";
  }

  getTypeScale(int value) {
    switch (value) {
      case 1:
        return 'Cân nhập';
      case 2:
        return 'Cân xuất';
      case 3:
        return 'Cân dịch vụ';
      case 4:
        return 'Cân chuyển kho';
      case 5:
        return 'Cân xuất thẳng';
      default:
        return '---';
    }
  }

  getClassify(int value) {
    switch (value) {
      case 1:
        return 'Không cần sàng';
      case 2:
        return 'Cần sàng';
      default:
        return '---';
    }
  }
  // getStatusString(int value) {
  //   switch (value) {
  //     case 2:
  //       return 'Đang cân';
  //     case 3:
  //       return 'Tạm dừng';
  //     case 4:
  //       return 'Đã cân (chưa KCS)';
  //     case 5:
  //       return 'Đã KCS';
  //     case 6:
  //       return 'Chốt kế toán';
  //     default:
  //       return '---';
  //   }
  // }

  Color getBorderColor(int value) {
    switch (value) {
      case 2:
        return ColorHex.border_2;
      case 3:
        return ColorHex.border_3;
      case 4:
        return ColorHex.border_4;
      case 5:
        return ColorHex.border_5;
      case 6:
        return ColorHex.border_6;
      default:
        return Colors.transparent;
    }
  }

  Color getBackgroundColor(int value) {
    switch (value) {
      case 2:
        return ColorHex.background_2;
      case 3:
        return ColorHex.background_3;
      case 4:
        return ColorHex.background_4;
      case 5:
        return ColorHex.background_5;
      case 6:
        return ColorHex.background_6;
      default:
        return Colors.transparent;
    }
  }

  Color gettextColor(int value) {
    switch (value) {
      case 2:
        return ColorHex.border_2;
      case 3:
        return ColorHex.border_3;
      case 4:
        return ColorHex.border_4;
      case 5:
        return ColorHex.border_5;
      case 6:
        return ColorHex.border_6;
      default:
        return Colors.transparent;
    }
  }

  Color gettextColorstate(int value) {
    switch (value) {
      case 0:
        return ColorHex.status_0;
      case 1:
        return ColorHex.status_1;
      case 2:
        return ColorHex.status_2;
      case 3:
        return ColorHex.status_3;
      case 4:
        return ColorHex.status_4;
      case 5:
        return ColorHex.status_5;
      default:
        return Colors.transparent;
    }
  }
}
