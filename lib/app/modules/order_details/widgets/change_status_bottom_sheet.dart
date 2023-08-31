import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:unicons/unicons.dart';

import '../../../widgets/constants.dart';
import '../controllers/order_details_controller.dart';

class ChangeOrderStatusBottomSheet extends StatelessWidget {
  const ChangeOrderStatusBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<OrderDetailsController>(
      init: OrderDetailsController(),
      builder: (controller) => Column(
        children: [
          //Headers
          Container(
            padding: REdgeInsets.symmetric(horizontal: 24, vertical: 12),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(color: AcnooAppColors.kLine, width: 1.2),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Filter',
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 14.spMax,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                InkWell(
                  onTap: () => Get.close(1),
                  child: Icon(Icons.close, size: 24.sp),
                )
              ],
            ),
          ),

          //Contents
          Expanded(
            child: Padding(
              padding: REdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DropdownButtonFormField2(
                      dropdownStyleData: DropdownStyleData(width: 366.w),
                      hint: Text('Select Status'),
                      decoration:
                          InputDecoration(labelText: 'Change Order Status'),
                      value: controller.selectedStatus.value,
                      items: controller.orderStatus
                          .map((e) => DropdownMenuItem(
                                child: Text(e),
                                value: e,
                              ))
                          .toList(),
                      onChanged: (value) {
                        controller.selectedStatus.value = value!;
                        controller.update();
                      }),
                  RSizedBox.vertical(20),
                  DropdownButtonFormField2(
                      dropdownStyleData: DropdownStyleData(width: 366.w),
                      hint: Text('Select Status'),
                      decoration: InputDecoration(labelText: 'Payment Status'),
                      value: controller.selectedPaymentStatus.value,
                      items: controller.paymentStatus
                          .map((e) => DropdownMenuItem(
                                child: Text(e),
                                value: e,
                              ))
                          .toList(),
                      onChanged: (value) {
                        controller.selectedPaymentStatus.value = value!;
                        controller.update();
                      }),
                  RSizedBox.vertical(20),

                  //Delivery Date
                  TextFormField(
                    readOnly: true,
                    decoration: InputDecoration(
                      labelText: 'Delivery Date',
                      hintText: 'Select Date',
                      suffixIcon: Icon(IconlyLight.calendar, size: 20.spMax),
                    ),
                    onTap: () => showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(2023),
                      lastDate: DateTime(2024),
                    ),
                  ),
                  RSizedBox.vertical(20),

                  InkWell(
                    onTap: () => Get.dialog(DeliveryTimePicker()),
                    child: InputDecorator(
                      decoration: InputDecoration(
                        labelText: 'Delivery Time',
                        suffixIcon: Icon(
                          UniconsLine.angle_down,
                          size: 24.spMax,
                        ),
                      ),
                      child: Text(
                        controller.selectedDeliveryTime.value,
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 16.spMax,
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),

          //Action Buttons
          Padding(
            padding: REdgeInsets.fromLTRB(24, 0, 24, 24),
            child: Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () => Get.close(1),
                    style: AcnooButtonStyle.kTertiaryButton,
                    child: Text('Cancel'),
                  ),
                ),
                RSizedBox(width: 18),
                Expanded(
                  child: TextButton(
                    onPressed: () => Get.back(),
                    style: AcnooButtonStyle.kPrimaryTextButton,
                    child: Text('Apply'),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}

class DeliveryTimePicker extends StatelessWidget {
  const DeliveryTimePicker({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<OrderDetailsController>(
      init: OrderDetailsController(),
      builder: (controller) {
        return Dialog(
          insetPadding: REdgeInsets.all(24),
          child: Padding(
            padding: REdgeInsets.fromLTRB(16, 12, 12, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(
                controller.deliveryTimes.length,
                (index) => Padding(
                  padding: REdgeInsets.only(
                    bottom:
                        index + 1 == controller.deliveryTimes.length ? 0 : 10,
                  ),
                  child: InkWell(
                    onTap: () {
                      controller.selectedDeliveryTime.value =
                          controller.deliveryTimes[index];
                      controller.update();
                      Get.close(1);
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          controller.deliveryTimes[index],
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 16.spMax,
                            fontWeight: FontWeight.w500,
                            color: controller.selectedDeliveryTime.value ==
                                    controller.deliveryTimes[index]
                                ? AcnooAppColors.kPrimary
                                : null,
                          ),
                        ),
                        controller.selectedDeliveryTime.value ==
                                controller.deliveryTimes[index]
                            ? Icon(
                                MdiIcons.check,
                                color: AcnooAppColors.kPrimary,
                              )
                            : SizedBox()
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
