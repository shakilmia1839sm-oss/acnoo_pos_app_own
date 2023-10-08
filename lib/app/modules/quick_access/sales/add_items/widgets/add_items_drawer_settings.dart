import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../controllers/add_items_controller.dart';

class AddItemsSettingsDrawer extends StatelessWidget {
  const AddItemsSettingsDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AddItemsController>(
      init: AddItemsController(),
      builder: (controller) => SafeArea(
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
                                    'Items Section',
                                    style:
                                        AcnooTextStyle.kSubtitleText.copyWith(
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                                RSizedBox(height: 4),
                                ...List.generate(
                                  controller.drawerSettings['Items Section']!
                                      .entries.length,
                                  (index) => BuildToggleRow(
                                    title: controller
                                        .drawerSettings['Items Section']!.keys
                                        .toList()[index],
                                    value: controller
                                        .drawerSettings['Items Section']!.values
                                        .toList()[index],
                                    onChanged: (value) {
                                      controller
                                          .drawerSettings['Items Section']!
                                          .values
                                          .toList()[index]
                                          .value = value;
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
                                    style:
                                        AcnooTextStyle.kSubtitleText.copyWith(
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                                RSizedBox(height: 4),
                                ...List.generate(
                                  controller.drawerSettings['Items Price']!
                                      .entries.length,
                                  (index) => BuildToggleRow(
                                    title: controller
                                        .drawerSettings['Items Price']!.keys
                                        .toList()[index],
                                    value: controller
                                        .drawerSettings['Items Price']!.values
                                        .toList()[index],
                                    onChanged: (value) {
                                      controller
                                          .drawerSettings['Items Price']!.values
                                          .toList()[index]
                                          .value = value;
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
      ),
    );
  }
}
