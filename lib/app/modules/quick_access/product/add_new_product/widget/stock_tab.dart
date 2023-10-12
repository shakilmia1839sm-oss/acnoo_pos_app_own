import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:electronics_pos/app/widgets/constants.dart';
import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:unicons/unicons.dart';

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
                    suffixIcon: IconButton(
                      onPressed: () => Get.dialog(
                        QtySerialPopup(
                          productName: controller.productNameController.text,
                          serialNumbers: controller.serialNumbers,
                          maxLimit: int.parse(
                              controller.productQtyController.text.isEmpty
                                  ? '0'
                                  : controller.productQtyController.text),
                        ),
                      ),
                      icon: Icon(FeatherIcons.list),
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
                              fontSize: 16.spMax,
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
                                  await Get.offNamed('/unit-list')!.then(
                                    (value) => controller.update(),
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
                              fontSize: 16.spMax,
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
                                  await Get.offNamed('/warehouse-list')!.then(
                                    (value) => controller.update(),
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

class QtySerialPopup extends StatefulWidget {
  const QtySerialPopup({
    Key? key,
    this.productName,
    required this.serialNumbers,
    required this.maxLimit,
  }) : super(key: key);

  final String? productName;
  final List<String> serialNumbers;
  final int maxLimit;

  @override
  State<QtySerialPopup> createState() => _QtySerialPopupState();
}

class _QtySerialPopupState extends State<QtySerialPopup> {
  final GlobalKey<FormState> serialFormKey = GlobalKey<FormState>();
  final TextEditingController serialNumberController = TextEditingController();
  final scrollController = ScrollController();

  List<String> tempSerialNumbers = <String>[];

  bool handleAddSerialNumber(String value) {
    if (tempSerialNumbers.length < widget.maxLimit) {
      if (value.isNotEmpty) {
        if (!tempSerialNumbers.contains(value.trim())) {
          tempSerialNumbers.add(value.trim());
          return true;
        }
      }
    }
    setState(() => tempSerialNumbers);
    return false;
  }

  @override
  void initState() {
    tempSerialNumbers.addAll(widget.serialNumbers);
    super.initState();
  }

  @override
  Widget build(BuildContext popupContext) {
    return Dialog(
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      insetPadding: REdgeInsets.all(24),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: REdgeInsets.fromLTRB(24, 11, 11, 11),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: AcnooAppColors.kLine),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Opening Stock - ${widget.maxLimit}',
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 18.spMax,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        '${widget.productName ?? ''}',
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 14.spMax,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  InkResponse(
                    onTap: () => Get.close(1),
                    child: Icon(
                      Icons.close,
                      size: 24.spMax,
                      color: AcnooAppColors.kPrimary,
                    ),
                  ).marginOnly(right: 16.w)
                ],
              ),
            ),
            Padding(
              padding: REdgeInsets.fromLTRB(22, 16, 22, 24),
              child: Column(
                children: [
                  //Heading / Title
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Serial Number',
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 14.spMax,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        '${tempSerialNumbers.length}/${widget.maxLimit} Entered',
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 14.spMax,
                          fontWeight: FontWeight.w500,
                          color: AcnooAppColors.kParagraphColor,
                        ),
                      )
                    ],
                  ),
                  RSizedBox(height: 6),

                  //Serial Number Field
                  Form(
                    key: serialFormKey,
                    child: TextFormField(
                      controller: serialNumberController,
                      decoration: InputDecoration(
                        contentPadding: REdgeInsets.fromLTRB(16, 8, 8, 8),
                        hintText: 'Enter/Scan',
                        suffixIcon: InkWell(
                          onTap: () {
                            if (serialFormKey.currentState!.validate()) {
                              bool isAdded = handleAddSerialNumber(
                                serialNumberController.text,
                              );
                              isAdded ? serialNumberController.clear() : null;

                              setState(() {});
                            }
                          },
                          child: Container(
                            width: 65.w,
                            margin: REdgeInsets.all(5),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: AcnooAppColors.kPrimary,
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Text(
                              'Add',
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                                color: AcnooAppColors.kWhite,
                              ),
                            ),
                          ),
                        ),
                      ),
                      validator: (value) {
                        if (tempSerialNumbers.contains(
                          value?.trim(),
                        )) {
                          return "Serial No. exists";
                        } else if (tempSerialNumbers.length >=
                            widget.maxLimit) {
                          return "Maximum number reached";
                        }
                        return null;
                      },
                    ),
                  ),
                  RSizedBox(height: 20),

                  //Serial Number's List
                  Container(
                    height: 296.h,
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      // border: Border.all(
                      //   color: AcnooAppColors.kLine,
                      //   width: 2.5,
                      // ),
                    ),
                    child: tempSerialNumbers.isEmpty
                        ? Center(
                            child: Text(
                              'No Serial Numbers added',
                              style: AcnooTextStyle.kSubtitleText
                                  .copyWith(fontSize: 16.spMax),
                            ),
                          )
                        : RawScrollbar(
                            controller: scrollController,
                            radius: Radius.circular(16),
                            thumbVisibility: true,
                            trackVisibility: true,
                            trackColor: AcnooAppColors.kLine,
                            thumbColor: AcnooAppColors.kWhite,
                            crossAxisMargin: 2,
                            child: ListView.builder(
                              controller: scrollController,
                              padding: REdgeInsets.symmetric(
                                  horizontal: 16, vertical: 12),
                              shrinkWrap: true,
                              itemCount: tempSerialNumbers.length,
                              itemBuilder: (context, index) => Padding(
                                padding: REdgeInsets.symmetric(vertical: 10),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "${tempSerialNumbers[index]}",
                                      style:
                                          AcnooTextStyle.kSubtitleText.copyWith(
                                        fontSize: 14.spMax,
                                        fontWeight: FontWeight.w500,
                                        color: AcnooAppColors.kParagraphColor,
                                      ),
                                    ),
                                    InkWell(
                                      onTap: () {
                                        print('called');
                                        tempSerialNumbers
                                            .remove(tempSerialNumbers[index]);
                                        setState(() => tempSerialNumbers);
                                      },
                                      child: Icon(
                                        Icons.close,
                                        size: 16.spMax,
                                        color: AcnooAppColors.kParagraphColor,
                                      ),
                                    )
                                  ],
                                ).marginOnly(right: 20),
                              ),
                            ),
                          ),
                  ),
                  RSizedBox(height: 24),

                  //Action Button
                  Row(
                    children: [
                      Expanded(
                        child: TextButton(
                          onPressed: () => Navigator.pop(popupContext),
                          style: AcnooButtonStyle.kTertiaryButton,
                          child: Text('Close'),
                        ),
                      ),
                      RSizedBox(width: 20),
                      Expanded(
                        child: TextButton(
                          onPressed: () => setState(
                            () {
                              widget.serialNumbers.clear();
                              widget.serialNumbers.addAll(tempSerialNumbers);
                              Navigator.pop(popupContext);
                            },
                          ),
                          style: AcnooButtonStyle.kPrimaryTextButton,
                          child: Text('Save'),
                        ),
                      )
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
