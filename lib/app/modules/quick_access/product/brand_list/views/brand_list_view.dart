import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';

import '../../../../../../services/language/lang_keys.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../../../../widgets/empty_view.dart';
import '../controllers/brand_list_controller.dart';

class BrandListView extends StatelessWidget {
  const BrandListView({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder<BrandListController>(
      init: BrandListController(),
      builder: (controller) => GestureDetector(
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: Scaffold(
          appBar: AppBar(title: Text(LangKeys.brandList.tr)),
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
                    '/add-brand',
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
                : controller.brandsRepo.brands.isEmpty
                    ? AcnooEmptyScreen(
                        yourMsg: LangKeys.noBrandAddedYet.tr,
                      )
                    : ListView.builder(
                        keyboardDismissBehavior:
                            ScrollViewKeyboardDismissBehavior.onDrag,
                        itemCount: controller.brandsRepo.brands.length,
                        itemBuilder: (context, index) {
                          controller.foundBrand(
                            controller.brandsRepo.brands[index].name
                                ?.toLowerCase()
                                .contains(
                                  controller.searchController.text
                                      .toLowerCase(),
                                ),
                          );
                          final brand = controller.brandsRepo.brands[index];

                          return Visibility(
                            visible: controller.foundBrand.value,
                            child: InkWell(
                              onTap: () => Get.arguments == null
                                  ? null
                                  : Get.back(result: brand.id),
                              child: Container(
                                padding: REdgeInsets.fromLTRB(20, 16, 20, 16),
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
                                      brand.name ?? '',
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
                                            '/add-brand',
                                            arguments: {
                                              'isEditMode': true,
                                              'editValue': brand,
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
                                                  LangKeys.areYouSureYouWantToDeleteThisBrand,
                                              onCancel: () => Get.close(1),
                                              onYes: () async {
                                                await controller
                                                    .deleteBrand(brand.id)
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
