import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:iconly/iconly.dart';

import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../../../../widgets/empty_view.dart';
import '../controllers/unit_list_controller.dart';

class UnitListView extends GetView<UnitListController> {
  const UnitListView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Unit List')),
      body: AcnooScaffoldContainer(
        topBar: Padding(
          padding: REdgeInsets.all(24),
          child: Row(
            children: [
              Expanded(
                child: TextFormField(
                  decoration: InputDecoration(
                    prefixIcon: Icon(FeatherIcons.search),
                    hintText: 'Search here...',
                  ),
                ),
              ),
              RSizedBox(width: 16),
              InkWell(
                onTap: () => Get.toNamed(
                  '/add-unit',
                  arguments: {'isEditMode': false},
                ),
                child: Container(
                  height: 50.h,
                  width: 50.h,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    border: Border.all(
                      color: AcnooAppColors.kPrimary,
                    ),
                  ),
                  child: Icon(
                    Icons.add,
                    color: AcnooAppColors.kPrimary,
                  ),
                ),
              )
            ],
          ),
        ),
        child: Obx(
          () => controller.unitList.isEmpty
              ? AcnooEmptyScreen(
                  yourMsg: 'No Unit Added Yet',
                )
              : ListView.builder(
                  itemCount: controller.unitList.length,
                  itemBuilder: (context, index) => Container(
                    padding: REdgeInsets.fromLTRB(24, 16, 22, 16),
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(color: AcnooAppColors.kLine),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          controller.unitList[index],
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 16.spMax,
                            color: AcnooAppColors.k02,
                          ),
                        ),
                        Row(
                          children: [
                            InkWell(
                              onTap: () => Get.toNamed(
                                '/add-unit',
                                arguments: {
                                  'isEditMode': true,
                                  'editValue': controller.unitList[index],
                                },
                              ),
                              child: Icon(
                                IconlyLight.edit,
                                size: 20.spMax,
                                color: AcnooAppColors.k09,
                              ),
                            ),
                            RSizedBox.horizontal(16),
                            InkWell(
                              onTap: () => Get.dialog(
                                ShowRemoveAlert(
                                  msg:
                                      'Are you sure you want to remove this brand?',
                                  onCancel: () => Get.close(1),
                                  onYes: () {
                                    controller.unitList.removeAt(index);
                                    Get.close(1);
                                  },
                                ),
                              ),
                              child: Icon(
                                IconlyLight.delete,
                                size: 20.spMax,
                                color: AcnooAppColors.k06,
                              ),
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                ),
        ),
      ),
    );
  }
}
