import 'package:electronics_pos/app/modules/quick_access/product/unit_list/controllers/unit_list_controller.dart';
import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';

import '../../../../../../services/language/lang_keys.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../../../../widgets/empty_view.dart';

class UnitListView extends StatelessWidget {
  const UnitListView({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder<UnitListController>(
      init: UnitListController(),
      builder: (controller) => GestureDetector(
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: Scaffold(
          appBar: AppBar(title: Text(LangKeys.unitList.tr)),
          body: AcnooScaffoldContainer(
            topBar: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Warehouse SearchField
                Expanded(
                  child: TextFormField(
                    controller: controller.searchController,
                    decoration: InputDecoration(
                      prefixIcon: Icon(FeatherIcons.search),
                      hintText: LangKeys.searchHere.tr,
                    ),
                    onChanged: (value) => controller.update(),
                  ).marginOnly(right: 16.w),
                ),

                // Add Warehouse Button
                InkWell(
                  onTap: () async => await Get.toNamed(
                    '/add-unit',
                    arguments: {'isEditMode': false},
                  )?.then((value) => controller.update()),
                  child: Container(
                    height: 48.w,
                    width: 48.w,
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
            ).marginAll(20.h),
            child: controller.isLoading.value
                ? Center(child: CircularProgressIndicator())
                : controller.unitsRepo.units.isEmpty
                    ? AcnooEmptyScreen(
                        yourMsg: LangKeys.noUnitAddedYet.tr,
                      )
                    : ListView.builder(
                        keyboardDismissBehavior:
                            ScrollViewKeyboardDismissBehavior.onDrag,
                        itemCount: controller.unitsRepo.units.length,
                        itemBuilder: (context, index) {
                          controller.foundUnit(
                            controller.unitsRepo.units[index].name
                                ?.toLowerCase()
                                .contains(
                                  controller.searchController.text
                                      .toLowerCase(),
                                ),
                          );
                          final unit = controller.unitsRepo.units[index];

                          return Visibility(
                            visible: controller.foundUnit.value,
                            child: InkWell(
                              onTap: () => Get.arguments == null
                                  ? null
                                  : Get.back(result: unit.id),
                              child: Container(
                                padding: REdgeInsets.fromLTRB(24, 16, 22, 16),
                                decoration: BoxDecoration(
                                  border: Border(
                                    bottom:
                                        BorderSide(color: AcnooAppColors.kLine),
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      unit.name ?? 'N/A',
                                      style:
                                          AcnooTextStyle.kSubtitleText.copyWith(
                                        fontSize: 16.spMax,
                                        color: AcnooAppColors.k02,
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        InkWell(
                                          onTap: () async => await Get.toNamed(
                                            '/add-unit',
                                            arguments: {
                                              'isEditMode': true,
                                              'editValue': unit,
                                            },
                                          )!
                                              .then(
                                            (value) => controller.update(),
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
                                                  LangKeys.areYouSureYouWantToDeleteThisUnit.tr,
                                              onCancel: () => Get.close(1),
                                              onYes: () async {
                                                await controller
                                                    .deleteUnit(unit.id)
                                                    .then((_) =>
                                                        controller.update());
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
                          );
                        },
                      ),
          ),
        ),
      ),
    );
  }
}
