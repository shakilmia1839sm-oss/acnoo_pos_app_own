import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';

import '../../../../../../services/language/lang_keys.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../../../../widgets/empty_view.dart';
import '../controllers/category_list_controller.dart';

class CategoryListView extends StatelessWidget {
  const CategoryListView({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder<CategoryListController>(
      init: CategoryListController(),
      builder: (controller) => GestureDetector(
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: Scaffold(
          appBar: AppBar(title: Text(LangKeys.categoryList.tr)),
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
                    '/add-category',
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
                : controller.categoryRepo.categories.isEmpty
                    ? AcnooEmptyScreen(
                        yourMsg: LangKeys.noCategoryAdded.tr,
                      )
                    : ListView.builder(
                        keyboardDismissBehavior:
                            ScrollViewKeyboardDismissBehavior.onDrag,
                        padding: REdgeInsets.symmetric(horizontal: 20),
                        itemCount: controller.categoryRepo.categories.length,
                        itemBuilder: (context, index) {
                          controller.foundCategory(
                            controller.categoryRepo.categories[index].name
                                .toLowerCase()
                                .contains(
                                  controller.searchController.text
                                      .toLowerCase(),
                                ),
                          );

                          final category =
                              controller.categoryRepo.categories[index];
                          return Visibility(
                            visible: controller.foundCategory.value,
                            child: Padding(
                              padding: REdgeInsets.only(bottom: 6),
                              child: InkWell(
                                onTap: () => Get.arguments == null
                                    ? null
                                    : Get.back(result: category.id),
                                child: Container(
                                  padding: REdgeInsets.symmetric(vertical: 12),
                                  decoration: BoxDecoration(
                                    border: Border(
                                      bottom: BorderSide(
                                          color: AcnooAppColors.kLine),
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            //Category Title
                                            Text(
                                              controller.categoryRepo
                                                  .categories[index].name,
                                              style: AcnooTextStyle
                                                  .kSubtitleText
                                                  .copyWith(
                                                fontSize: 16.spMax,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                            const RSizedBox.vertical(4),
                                          ],
                                        ),
                                      ),
                                      Row(
                                        children: [
                                          InkWell(
                                            onTap: () async =>
                                                await Get.toNamed(
                                              '/add-category',
                                              arguments: {
                                                'isEditMode': true,
                                                'editCategoryValue': controller
                                                    .categoryRepo
                                                    .categories[index],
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
                                          const RSizedBox.horizontal(16),
                                          InkWell(
                                            onTap: () => Get.dialog(
                                              ShowRemoveAlert(
                                                msg:
                                                    LangKeys.areYouSureYouWantToDeleteThisCategory.tr,
                                                onCancel: () => Get.close(1),
                                                onYes: () async {
                                                  await controller
                                                      .deleteCategory(controller
                                                          .categoryRepo
                                                          .categories[index]
                                                          .id)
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
