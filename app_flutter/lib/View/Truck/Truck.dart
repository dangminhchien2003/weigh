import 'package:app_flutter/Controller/Truck/TruckController.dart';
import 'package:app_flutter/Utils/Utils.dart';
import 'package:app_flutter/View/Truck/AddTruck.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class Truck extends StatelessWidget {
  const Truck({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(Truckcontroller());
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF2D74FF),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_outlined),
          color: Colors.white,
          onPressed: () => Get.back(),
        ),
        title: const Text(
          'Quản lý xe',
          style: TextStyle(
              fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white),
        ),
      ),
      body: Obx(
        () => (controller.isLoading.value)
            ? const Center(child: CircularProgressIndicator())
            : Stack(
                children: [
                  Column(
                    children: [
                      Container(
                        color: const Color.fromARGB(255, 238, 238, 238),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 20.0, horizontal: 20.0),
                          child: TextField(
                            controller: controller.textSearch,
                            onChanged: (value) => controller.onSearchChanged(),
                            decoration: InputDecoration(
                              hintText: "Nhập từ khóa tìm kiếm...",
                              hintStyle: const TextStyle(fontSize: 14),
                              filled: true,
                              fillColor: Colors.white,
                              contentPadding:
                                  const EdgeInsets.symmetric(horizontal: 20.0),
                              prefixIcon: const Icon(Icons.search),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(30),
                                borderSide: BorderSide.none,
                              ),
                              suffixIcon: Padding(
                                padding: const EdgeInsets.all(20.0),
                                child: GestureDetector(
                                  onTap: () => bottomSheetFilter(
                                      context: context, controller: controller),
                                  child: SvgPicture.asset(
                                    'assets/icons/filter.svg',
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Container(
                        width: Get.width,
                        color: const Color.fromARGB(255, 238, 238, 238),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 15.0, vertical: 10.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              "DANH SÁCH XE HÀNG:",
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.w400),
                            ),
                            Text(
                              "${controller.truckList.length}",
                              style: const TextStyle(
                                  fontSize: 16,
                                  color: Colors.blue,
                                  fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                      Obx(
                        () => (controller.truckList.isEmpty)
                            ? const Center(child: Text("Không có dữ liệu"))
                            : Expanded(
                                child: ListView.builder(
                                  controller: controller.scrollController,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 20.0),
                                  itemCount: controller.truckList.length,
                                  itemBuilder: (context, index) {
                                    return PriceCard(
                                      controller: controller,
                                      index: index,
                                    );
                                  },
                                ),
                              ),
                      ),
                    ],
                  ),
                  Positioned(
                    bottom: 20.0,
                    right: 20.0,
                    child: GestureDetector(
                      onTap: () => Get.to(() => const Addtruck()),
                      child: const CircleAvatar(
                        radius: 30.0,
                        backgroundColor: Colors.blue,
                        child: Icon(Icons.add, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  void bottomSheetFilter({
    required BuildContext context,
    required Truckcontroller controller,
  }) async {
    RxList<String> teamSelectListCache = RxList<String>();
    RxString selectedStatusCache = "".obs;

    teamSelectListCache.addAll(controller.selectList);
    selectedStatusCache.value = controller.selectedStatus.value;

    controller.isTruckLoading.value = true;
    await controller.getWeighingSlip();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.95,
          builder: (context, scrollController) {
            return Container(
              color: Colors.white,
              padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom),
              child: Obx(
                () => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Bộ lọc',
                            style: TextStyle(
                                fontWeight: FontWeight.w700, fontSize: 18),
                          ),
                          InkWell(
                            onTap: () => Navigator.pop(context),
                            child: const Icon(Icons.close),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Trạng thái',
                            style: TextStyle(
                                fontWeight: FontWeight.w700, fontSize: 14),
                          ),
                          const SizedBox(height: 8),
                          DropdownButtonFormField<String>(
                            value: selectedStatusCache.value.isEmpty
                                ? null
                                : selectedStatusCache.value,
                            decoration: InputDecoration(
                              contentPadding: const EdgeInsets.symmetric(
                                  vertical: 8, horizontal: 12),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            items: ['Đang hoạt động', 'Không hoạt động']
                                .map((status) => DropdownMenuItem(
                                      value: status,
                                      child: Text(status),
                                    ))
                                .toList(),
                            onChanged: (value) {
                              selectedStatusCache.value = value ?? "";
                            },
                            hint: const Text('Chọn trạng thái...'),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.5),
                            blurRadius: 10,
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          ElevatedButton(
                            onPressed: () {
                              controller.selectList.clear();
                              controller.selectedStatus.value = "";
                              controller.refreshData();
                              Navigator.pop(context);
                            },
                            child: const Text("Xóa bộ lọc"),
                          ),
                          const SizedBox(width: 16),
                          ElevatedButton(
                            onPressed: () {
                              controller.selectList = teamSelectListCache;

                              controller.selectedStatus.value =
                                  selectedStatusCache.value == 'Đang hoạt động'
                                      ? '1'
                                      : selectedStatusCache.value ==
                                              'Không hoạt động'
                                          ? '0'
                                          : '';
                              controller.refreshData();
                              Navigator.pop(context);
                            },
                            child: Text(
                              "Áp dụng (${teamSelectListCache.length + (selectedStatusCache.value.isNotEmpty ? 1 : 0)})",
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}

class PriceCard extends StatelessWidget {
  final Truckcontroller controller;
  final int index;

  const PriceCard({super.key, required this.index, required this.controller});

  @override
  Widget build(BuildContext context) {
    final slip = controller.truckList[index];
    if (slip == null) {
      return const SizedBox.shrink(); // Trả về widget trống nếu slip null
    }

    final colorValue = Utils.gettextColor(slip.status ?? 0);

    return Card(
      color: Colors.white,
      margin: const EdgeInsets.symmetric(vertical: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildRow(
              label: 'Trạng thái:',
              value: slip.status == 1 ? 'Hoạt động' : 'Không hoạt động',
              color: slip.status == 1 ? Colors.green : Colors.red,
            ),
            _buildRow(
                label: 'Mã xe:', value: slip.code ?? '--', color: Colors.black),
            _buildRow(
              label: 'Biển số xe:',
              value: slip.licensePalate ?? '--',
              color: Colors.black,
            ),
            _buildRow(
              label: 'Số lượng RFID:',
              value: '${slip.rfid?.length ?? 0}',
              color: Colors.blue,
              icon: const Icon(
                Icons.remove_red_eye,
                color: Colors.blue,
                size: 16,
              ),
            ),
            _buildRow(
                label: 'Loại xe:',
                value: slip.trucktype ?? '--',
                color: Colors.black),
            _buildRow(
              label: 'Phân loại xe:',
              value: slip.ownerType?.toString() ?? '--',
              color: Colors.black,
            ),
            _buildRow(
                label: 'Người quản lý:',
                value: slip.managerUu?.fullName ?? '--',
                color: Colors.black),
            _buildRow(
                label: 'KL nhỏ nhất (kg):',
                value: '${slip.minWeight ?? 0}',
                color: Colors.black),
            _buildRow(
                label: 'KL lớn nhất (kg):',
                value: '${slip.maxWeight ?? 0}',
                color: Colors.black),
            // Actions
            _buildActions(slip.status ?? 0),
          ],
        ),
      ),
    );
  }
}

Widget _buildRow({
  required String label,
  required String value,
  required Color color,
  Widget? icon,
}) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 10.0),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontSize: 12)),
        Row(
          children: [
            Text(value, style: TextStyle(fontSize: 12, color: color)),
            if (icon != null) const SizedBox(width: 5),
            if (icon != null) icon,
          ],
        ),
      ],
    ),
  );
}

Widget _buildActions(int status) {
  return Container(
    decoration: const BoxDecoration(
      border: Border(
        top: BorderSide(color: Color.fromARGB(255, 216, 215, 215)),
      ),
    ),
    padding: const EdgeInsets.only(top: 5.0),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        GestureDetector(
          onTap: () {},
          child: const Row(
            children: [
              Icon(
                Icons.edit,
                size: 16,
                color: Colors.blue,
              ),
              Text('Chỉnh sửa',
                  style: TextStyle(fontSize: 12, color: Colors.blue)),
            ],
          ),
        ),
        Container(
          height: 30,
          width: 1,
          color: const Color.fromARGB(255, 224, 224, 224),
        ),
        GestureDetector(
          onTap: () {},
          child: const Row(
            children: [
              Icon(Icons.lock, size: 16),
              Text('Khóa', style: TextStyle(fontSize: 12)),
            ],
          ),
        ),
      ],
    ),
  );
}
