import 'package:app_flutter/Controller/WeighingSlip/WeighingSlipController.dart';
import 'package:app_flutter/Controller/WeighingSlip/WeighingSlipDetailController.dart';
import 'package:app_flutter/Utils/Utils.dart';
import 'package:app_flutter/View/WeighingSlip/WeighingSlip.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Weighingslipdetail extends StatelessWidget {
  const Weighingslipdetail({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(WeighingSlipDetailController());
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue,
          automaticallyImplyLeading: false,
          toolbarHeight: 170,
          flexibleSpace: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                color: Colors.blue,
                padding: const EdgeInsets.only(left: 3, right: 16, top: 32),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        Get.back();
                      },
                      icon: Icon(
                        Icons.arrow_back_ios_outlined,
                        color: Colors.white,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        'Chi tiết phiếu cân',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () => Get.to(WeighingSlip()),
                      child: SvgPicture.asset(
                        'assets/icons/edit.svg',
                      ),
                    ),
                  ],
                ),
              ),
              Obx(
                () => controller.isLoading.value
                    ? const Center(child: CircularProgressIndicator())
                    : Container(
                        width: Get.width,
                        padding: EdgeInsets.only(left: 20, top: 10, bottom: 10),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border(
                            bottom: BorderSide(
                              width: 2,
                              color: Colors.grey,
                            ),
                          ),
                        ),
                        child: Row(
                          children: [
                            SvgPicture.asset('assets/icons/playy.svg'),
                            Padding(
                              padding: EdgeInsets.only(left: 10, right: 10),
                              child: Column(
                                children: [
                                  Text(
                                    controller.weighingSlipDetailModel.code ??
                                        'áassaáassa',
                                    style: TextStyle(color: Colors.blue),
                                  ),
                                  Text(
                                    'Phiếu nhập',
                                    style: TextStyle(fontSize: 12),
                                  )
                                ],
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                color: Utils.getBackgroundColor(
                                    controller.weighingSlipDetailModel.status ??
                                        2),
                                border: Border.all(
                                  color: Utils.getBorderColor(controller
                                          .weighingSlipDetailModel.status ??
                                      2),
                                  width: 0.5,
                                ),
                                borderRadius: BorderRadius.circular(15),
                              ),
                              padding: EdgeInsets.only(left: 5, right: 5),
                              child: Text(
                                Utils.getStatusString(
                                    controller.weighingSlipDetailModel.status ??
                                        0),
                                style: TextStyle(
                                    color: Utils.gettextColorstate(controller
                                            .weighingSlipDetailModel.status ??
                                        2)),
                              ),
                            ),
                          ],
                        ),
                      ),
              ),
              // Bottom part with TabBar
              Expanded(
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    color: Colors.white,
                    child: Align(
                      alignment:
                          Alignment.centerLeft, // Căn TabBar về phía trái
                      child: TabBar(
                        isScrollable: true,
                        indicatorColor: Colors.blue[800],
                        indicatorWeight: 3.0,
                        labelColor: Colors.blue,
                        unselectedLabelColor: Colors.blueGrey,
                        tabs: [
                          Tab(text: 'Chi tiết đơn hàng'),
                          Tab(text: 'Danh sách phiếu'),
                          Tab(text: 'Nhóm theo xe'),
                          Tab(text: 'Lịch sử'),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            Obx(
              () => controller.isLoading.value
                  ? const Center(child: CircularProgressIndicator())
                  : Container(
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            _buildDetailRow(
                              'Xác nhận sản lượng:',
                              Utils.getApprovalStatus(
                                  controller.weighingSlipDetailModel.state ??
                                      0),
                              Utils.gettextColorstate(
                                  controller.weighingSlipDetailModel.state ??
                                      2),
                            ),
                            _buildDetailRow(
                                'Kiểu cân:',
                                Utils.getWeightingType(controller
                                        .weighingSlipDetailModel.scalesType ??
                                    0),
                                Colors.black),
                            _buildDetailRow(
                              'Loại hàng:',
                              "${controller.weighingSlipDetailModel.productTypeUu?.name ?? '--'}",
                              Colors.black,
                            ),
                            _buildDetailRow(
                              'Quy cách:',
                              "${controller.weighingSlipDetailModel.specificationsUu?.name ?? '--'}",
                              Colors.black,
                            ),
                            _buildDetailRow(
                                'Phân loại:', 'Không cần sàng', Colors.black),
                            _buildDetailRow('Vận chuyển:',
                                'Đường bộ (98H 03284)', Colors.black),
                            _buildDetailRow(
                              'Từ:',
                              "${controller.weighingSlipDetailModel.fromUu?.name ?? '--'} - ",
                              Colors.black,
                              highlight: TextSpan(
                                text:
                                    "(${controller.weighingSlipDetailModel.fromUu?.parentUu?.name ?? '--'})",
                                style: TextStyle(color: Colors.black),
                              ),
                            ),
                            _buildDetailRow(
                              'Đến:',
                              "${controller.weighingSlipDetailModel.toUu?.name ?? '--'} - ",
                              Colors.black,
                              highlight: TextSpan(
                                text:
                                    "(${controller.weighingSlipDetailModel.toUu?.parentUu?.name ?? '--'})",
                                style: TextStyle(color: Colors.black),
                              ),
                            ),
                            _buildDetailRow(
                                'Cảng bốc dỡ:',
                                "${controller.weighingSlipDetailModel.port ?? '--'}  ",
                                Colors.black),
                            _buildDetailRow(
                                'Tổng khối lượng:',
                                "${controller.weighingSlipDetailModel.weightTotal ?? '--'}  ",
                                Colors.black),
                            _buildDetailRow(
                                'Xe chở hàng:', '3 xe', Colors.blue),
                            _buildDetailRow(
                                'Mô tả:',
                                "${controller.weighingSlipDetailModel.description ?? '--'}  ",
                                Colors.black),
                          ],
                        ),
                      ),
                    ),
            ),
            Container(
              padding: EdgeInsets.all(10),
              child: SingleChildScrollView(
                child: Column(children: [
                  Container(
                    height: 50,
                    width: 370,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                      border:
                          Border.all(color: Color.fromRGBO(228, 230, 236, 1)),
                    ),
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Tìm kiếm theo phiếu',
                        hintStyle:
                            TextStyle(color: Color.fromRGBO(189, 189, 189, 1)),
                        contentPadding:
                            EdgeInsets.symmetric(horizontal: 10, vertical: 10),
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
                              '05',
                              style: TextStyle(color: Colors.blue),
                            )
                          ],
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.0),
                    child: Container(
                      width: Get.width,
                      child: ListView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: 3, // Số lượng phiếu cân
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 16.0),
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(15),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.5),
                                    spreadRadius: 2,
                                    blurRadius: 5,
                                    offset: Offset(0, 3),
                                  ),
                                ],
                              ),
                              child: Column(
                                children: [
                                  _itemlistWeighingslip(
                                      'Số phiếu:', '2360', Colors.blue),
                                  _itemlistWeighingslip(
                                      'Biển số xe:', '14C-14548', Colors.black),
                                  _itemlistWeighingslip(
                                    'TL lần 1 (Tấn):',
                                    '31,430',
                                    Colors.black,
                                  ),
                                  _itemlistWeighingslip(
                                    'TL lần 2 (Tấn):',
                                    '17,010',
                                    Colors.black,
                                  ),
                                  _itemlistWeighingslip(
                                      'TL hàng (Tấn):', '14,420', Colors.black),
                                  _itemlistWeighingslip(
                                      'Cân lần 1:',
                                      'Cân số 5 * 11:27,08/10/2024',
                                      Colors.black),
                                  _itemlistWeighingslip(
                                      'Cân lần 2:',
                                      'Cân số 6 * 14:45,08/10/2024',
                                      Colors.black),
                                  _itemlistWeighingslip(
                                      'Ghi chú:', '--', Colors.black),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  )
                ]),
              ),
            ),
            Container(
              padding: EdgeInsets.only(top: 10),
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.0),
                  child: Container(
                    width: Get.width,
                    child: ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: 3, // Số lượng phiếu cân
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 16.0),
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(15),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.5),
                                  spreadRadius: 2,
                                  blurRadius: 5,
                                  offset: Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Column(
                              children: [
                                _itemGroupVehicle(
                                  title: 'Mã xe:',
                                  value: '66',
                                  valueColor: Colors.blue,
                                ),
                                _itemGroupVehicle(
                                  title: 'Biển số xe:',
                                  value: '14C-14548',
                                  valueColor: Colors.black,
                                ),
                                _itemGroupVehicle(
                                  title: 'Số lượng RFID:',
                                  value: '1',
                                  valueColor: Colors.black,
                                  icon: Icons
                                      .remove_red_eye, // Thêm icon hình mắt
                                ),
                                _itemGroupVehicle(
                                  title: 'Loại xe:',
                                  value: 'Xe KV cảng xuất khẩu',
                                  valueColor: Colors.black,
                                ),
                                _itemGroupVehicle(
                                  title: 'Người quản lý:',
                                  value: '--',
                                  valueColor: Colors.black,
                                ),
                                _itemGroupVehicle(
                                  title: 'KL nhỏ nhất (kg):',
                                  value: '16.560',
                                  valueColor: Colors.black,
                                ),
                                _itemGroupVehicle(
                                  title: 'KL lớn nhất (kg):',
                                  value: '16.800',
                                  valueColor: Colors.black,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
            Container(
              padding: EdgeInsets.only(top: 10),
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.0),
                  child: Container(
                    width: Get.width,
                    child: ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: 3, // Số lượng phiếu cân
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 16.0),
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(15),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.5),
                                  spreadRadius: 2,
                                  blurRadius: 5,
                                  offset: Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Column(
                              children: [
                                _itemHistory(
                                    'Hành động:', 'Duyệt phiếu', Colors.green),
                                _itemHistory('Thời gian:', '10:15,28/10/2024',
                                    Colors.black),
                                _itemHistory(
                                  'Tài khoản',
                                  'tuanma',
                                  Colors.black,
                                ),
                                _itemHistory(
                                  'Lý do:',
                                  '--',
                                  Colors.black,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String title, String value, Color valueColor,
      {TextSpan? highlight}) {
    return Container(
      decoration: BoxDecoration(
          border: Border(bottom: BorderSide(width: 0.5, color: Colors.grey))),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 11),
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
                        highlight,
                      ],
                    ),
                  )
                : Text(value,
                    style: TextStyle(color: valueColor, fontSize: 13)),
          ],
        ),
      ),
    );
  }

  Widget _itemlistWeighingslip(String title, String value, Color valueColor,
      {TextSpan? highlight}) {
    return Container(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 7),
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
                        highlight,
                      ],
                    ),
                  )
                : Text(value,
                    style: TextStyle(color: valueColor, fontSize: 13)),
          ],
        ),
      ),
    );
  }

  Widget _itemHistory(String title, String value, Color valueColor,
      {TextSpan? highlight}) {
    return Container(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 7),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title, style: TextStyle(color: Colors.black, fontSize: 13)),
            Text(value, style: TextStyle(color: valueColor, fontSize: 13)),
          ],
        ),
      ),
    );
  }

  Widget _itemGroupVehicle({
    required String title,
    required String value,
    required Color valueColor,
    IconData? icon, // Thêm icon tùy chọn
  }) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              color: Colors.black,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          Row(
            children: [
              Text(
                value,
                style: TextStyle(
                  color: valueColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              if (icon != null) ...[
                SizedBox(width: 5), // Khoảng cách giữa value và icon
                Icon(
                  icon,
                  color: Colors.blue, // Màu của icon
                  size: 18, // Kích thước icon
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
