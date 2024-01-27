import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../data/business/business_settings/business_settings_repo.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../controllers/add_items_controller.dart';

class AddItemsSettingsDrawer extends StatelessWidget {
  const AddItemsSettingsDrawer({
    super.key,
    required this.controller,
  });

  final AddItemsController controller;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Drawer(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.horizontal(
            left: Radius.circular(24),
          ),
        ),
        child: Column(
          children: [
            //Title
            Container(
              padding: REdgeInsets.fromLTRB(16, 24, 16, 16),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: AcnooAppColors.kLine,
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'Add Item Settings',
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 16.spMax, fontWeight: FontWeight.w500),
                  ),
                  InkWell(
                    onTap: () => Get.close(1),
                    child: Icon(Icons.close),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: REdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          //Items Section
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                color: Color(0xffDFE7FF),
                                padding: REdgeInsets.symmetric(horizontal: 4),
                                child: Text(
                                  'Add Product/Item',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              RSizedBox(height: 4),
                              ...controller.drawerSettings["item_info"]!.entries
                                  .where((element) => controller.fieldsNeeded
                                      .contains(element.key))
                                  .map(
                                    (entry) => BuildToggleRow(
                                      title: controller
                                              .businessSettings.titleDict
                                              .getSettingsTitle(
                                            ABSettingsType.PRODUCT.titlePrefix +
                                                entry.key,
                                          ) ??
                                          '',
                                      value: entry.value,
                                      onChanged: (value) {
                                        controller.drawerSettings["item_info"]![
                                            entry.key] = value;
                                        controller.update();
                                      },
                                    ),
                                  ),
                            ],
                          ),
                          RSizedBox(height: 24),

                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                color: Color(0xffDFE7FF),
                                padding: REdgeInsets.symmetric(horizontal: 4),
                                child: Text(
                                  'Item Stock',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              RSizedBox(height: 4),
                              ...controller
                                  .drawerSettings["item_stock"]!.entries
                                  .where((element) => controller.fieldsNeeded
                                      .contains(element.key))
                                  .map(
                                    (entry) => BuildToggleRow(
                                      title: controller
                                              .businessSettings.titleDict
                                              .getSettingsTitle(
                                            ABSettingsType.PRODUCT.titlePrefix +
                                                entry.key,
                                          ) ??
                                          '',
                                      value: entry.value,
                                      onChanged: (value) {
                                        controller.drawerSettings[
                                            "item_stock"]![entry.key] = value;
                                        controller.update();
                                      },
                                    ),
                                  )
                            ],
                          ),
                          RSizedBox(height: 24),

                          //Items Price
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                color: Color(0xffDFE7FF),
                                padding: REdgeInsets.symmetric(horizontal: 4),
                                child: Text(
                                  'Items Price',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              RSizedBox(height: 4),
                              ...controller.drawerSettings["price"]!.entries
                                  .where((element) => controller.fieldsNeeded
                                      .contains(element.key))
                                  .map(
                                    (entry) => BuildToggleRow(
                                      title: controller
                                              .businessSettings.titleDict
                                              .getSettingsTitle(
                                            ABSettingsType.PRODUCT.titlePrefix +
                                                entry.key,
                                          ) ??
                                          '',
                                      value: entry.key == 'sale_price' ||
                                              entry.key == 'purchase_price'
                                          ? true
                                          : entry.value,
                                      onChanged: entry.key == 'sale_price' ||
                                              entry.key == 'purchase_price'
                                          ? null
                                          : (value) {
                                              controller.drawerSettings[
                                                  "price"]![entry.key] = value;
                                              controller.update();
                                            },
                                    ),
                                  ),
                            ],
                          ),
                          RSizedBox(height: 24),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
