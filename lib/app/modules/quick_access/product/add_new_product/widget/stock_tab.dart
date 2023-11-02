import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:electronics_pos/app/widgets/constants.dart';
import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:unicons/unicons.dart';

import '../../../../../widgets/theme/add_serial_no.dart';
import '../controllers/add_new_product_controller.dart';

class StockTab extends StatelessWidget {
  const StockTab({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AddNewProductController>(
      init: AddNewProductController(),
      builder: (controller) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          //Quantity
          Visibility(
            visible:
                controller.drawerSettings['Items Stock']!['Quantity']!.value,
            child: Column(
              children: [
                TextFormField(
                  controller: controller.productQtyController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Quantity*',
                    hintText: 'Enter Quantity',
                    suffixIcon: Visibility(
                      visible: controller
                          .drawerSettings['Items Stock']!['Serial No']!.value,
                      child: IconButton(
                        onPressed: () => Get.dialog(
                          QtySerialPopup(
                            productName: controller.productNameController.text,
                            serialNumbers: controller.serialNumbers,
                            maxLimit: int.parse(controller
                                        .productQtyController.text.isEmpty
                                    ? '0'
                                    : controller.productQtyController.text) +
                                int.parse(
                                    controller.freeQtyController.text.isEmpty
                                        ? '0'
                                        : controller.freeQtyController.text),
                          ),
                        ),
                        icon: Icon(FeatherIcons.list),
                      ),
                    ),
                  ),
                ),
                RSizedBox(height: 20),
              ],
            ),
          ),

          //Free Quantity
          Visibility(
            visible: controller
                .drawerSettings['Items Stock']!['Free Items Qty']!.value,
            child: Column(
              children: [
                TextFormField(
                  controller: controller.freeQtyController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Free Quantity',
                    hintText: 'Enter Free Quantity',
                  ),
                ),
                RSizedBox(height: 20),
              ],
            ),
          ),

          //Product Units
          Visibility(
            visible: controller
                .drawerSettings['Items Stock']!['Product Units']!.value,
            child: Column(
              children: [
                DropdownButtonFormField2(
                  hint: Text('Select Unit'),
                  decoration: InputDecoration(
                    labelText: 'Product Units',
                  ),
                  style: AcnooTextStyle.kSubtitleText
                      .copyWith(color: AcnooAppColors.k02),
                  iconStyleData:
                      IconStyleData(icon: Icon(UniconsLine.angle_down)),
                  dropdownStyleData: DropdownStyleData(
                    width: 366.w,
                    maxHeight: 300.h,
                    decoration:
                        BoxDecoration(borderRadius: BorderRadius.circular(6)),
                  ),
                  items: [
                    //First Item
                    DropdownMenuItem(
                      enabled: false,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Select Unit',
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 14.spMax,
                              color: AcnooAppColors.k03,
                            ),
                          ),
                          Text.rich(
                            TextSpan(
                              text: '+ Add New',
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 14.spMax,
                                color: AcnooAppColors.kPrimary,
                              ),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () async {
                                  controller.selectedUnit = null;
                                  await Get.offNamed(
                                    '/unit-list',
                                    //Sending blank object to trigger !=null condition on CategoryListView
                                    arguments: {},
                                  )?.then(
                                    (value) {
                                      controller.selectedUnit = value;
                                      controller.update();
                                    },
                                  );
                                },
                            ),
                          )
                        ],
                      ),
                    ),
                    //Unit List
                    ...controller.unitRepo.units.map(
                      (unit) => DropdownMenuItem(
                        child: Text(unit.name),
                        value: unit.id,
                      ),
                    ),
                  ],
                  value: controller.selectedUnit,
                  onChanged: (value) {
                    print(value);
                    controller.selectedUnit = value;
                    controller.update();
                  },
                ),
                RSizedBox(height: 20),
              ],
            ),
          ),

          //Warehouse
          Visibility(
            visible:
                controller.drawerSettings['Items Stock']!['Warehouse']!.value,
            child: Column(
              children: [
                DropdownButtonFormField2(
                  hint: Text('Select Warehouse'),
                  decoration: InputDecoration(labelText: 'Warehouse'),
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 16.sp,
                    color: AcnooAppColors.k02,
                  ),
                  iconStyleData:
                      IconStyleData(icon: Icon(UniconsLine.angle_down)),
                  dropdownStyleData: DropdownStyleData(
                    width: 366.w,
                    maxHeight: 300.h,
                    decoration:
                        BoxDecoration(borderRadius: BorderRadius.circular(6)),
                  ),
                  items: [
                    //First Item
                    DropdownMenuItem(
                      enabled: false,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Select Warehouse',
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 14.spMax,
                              color: AcnooAppColors.k03,
                            ),
                          ),
                          Text.rich(
                            TextSpan(
                              text: '+ Add New',
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 14.spMax,
                                color: AcnooAppColors.kPrimary,
                              ),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () async {
                                  controller.selectedWarehouse = null;
                                  controller.update();
                                  await Get.offNamed(
                                    '/warehouse-list',
                                    //Sending blank object to trigger !=null condition on CategoryListView
                                    arguments: {},
                                  )?.then(
                                    (value) {
                                      controller.selectedWarehouse = value;
                                      controller.update();
                                    },
                                  );
                                },
                            ),
                          )
                        ],
                      ),
                    ),

                    //Brand List
                    ...List.generate(
                      controller.warehouseRepo.warehouseList.length,
                      (index) => DropdownMenuItem(
                        child: Text(
                            controller.warehouseRepo.warehouseList[index].name),
                        value: controller.warehouseRepo.warehouseList[index].id,
                      ),
                    )
                  ],
                  value: controller.selectedWarehouse ?? null,
                  onChanged: (value) {
                    controller.selectedWarehouse = value;
                    controller.update();
                  },
                ),
                RSizedBox(height: 20),
              ],
            ),
          ),

          //Low Stock Qty & Expire Date
          Visibility(
            visible: controller
                    .drawerSettings['Items Stock']!['Low Stock QTY']!.value ||
                controller.drawerSettings['Items Stock']!['Expire Date']!.value,
            child: Column(
              children: [
                Row(
                  children: [
                    //Low Stock Qty
                    Visibility(
                      visible: controller
                          .drawerSettings['Items Stock']!['Low Stock QTY']!
                          .value,
                      child: Expanded(
                        child: Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                controller: controller.lowStockController,
                                keyboardType: TextInputType.number,
                                decoration: InputDecoration(
                                  labelText: 'Low Stock Qty',
                                  hintText: 'Enter Qty',
                                ),
                              ),
                            ),
                            RSizedBox(width: 16),
                          ],
                        ),
                      ),
                    ),
                    Visibility(
                      visible: controller
                          .drawerSettings['Items Stock']!['Expire Date']!.value,
                      child: Expanded(
                        child: TextFormField(
                          controller: controller.expireDateController,
                          readOnly: true,
                          decoration: InputDecoration(
                            labelText: 'Expire Date',
                            hintText: 'Select Date',
                            // suffixIcon: Icon(IconlyLight.calendar),
                          ),
                          onTap: () => showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime(2023),
                            lastDate: DateTime(2024),
                          ).then(
                            (value) => controller.expireDateController.text =
                                DateFormat('dd MMM yyyy').format(value!),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                RSizedBox(height: 20),
              ],
            ),
          ),

          //Manufacturer
          Visibility(
            visible:
                controller.drawerSettings['Items Stock']!['Manufacture']!.value,
            child: Column(
              children: [
                TextFormField(
                  controller: controller.manufactureController,
                  decoration: InputDecoration(
                    labelText: 'Manufacturer',
                    hintText: 'Enter manufacture',
                  ),
                ),
                RSizedBox(height: 20),
              ],
            ),
          ),

          //Description
          Visibility(
            visible: controller
                .drawerSettings['Items Section']!['Description']!.value,
            child: TextFormField(
              maxLines: 3,
              decoration: InputDecoration(
                labelText: 'Description',
                hintText: 'Enter description',
              ),
            ),
          )
        ],
      ),
    );
  }
}
