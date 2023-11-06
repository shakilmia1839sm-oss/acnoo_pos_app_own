import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:electronics_pos/app/widgets/constants.dart';
import 'package:electronics_pos/app/widgets/empty_view.dart';
import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:iconly/iconly.dart';

import '../controllers/category_list_controller.dart';

class CategoryListView extends StatelessWidget {
  const CategoryListView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<CategoryListController>(
      init: CategoryListController(),
      builder: (controller) => GestureDetector(
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: Scaffold(
          appBar: AppBar(title: Text('Category List')),
          body: AcnooScaffoldContainer(
            topBar: Padding(
              padding: REdgeInsets.all(20),
              child: Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: controller.searchController,
                      decoration: InputDecoration(
                        prefixIcon: Icon(FeatherIcons.search),
                        hintText: 'Search here...',
                      ),
                      onChanged: (value) => controller.update(),
                    ),
                  ),
                  RSizedBox(width: 16),
                  InkWell(
                    onTap: () async => await Get.toNamed(
                      '/add-category',
                      arguments: {'isEditMode': false},
                    )!
                        .then((value) => controller.update()),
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
            child: controller.isLoading.value
                ? Center(child: CircularProgressIndicator())
                : controller.categoryRepo.categories.isEmpty
                    ? AcnooEmptyScreen(
                        yourMsg: 'No Category Added',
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
                                            RSizedBox.vertical(4),

                                            //Category Varients
                                            // Text.rich(
                                            //   TextSpan(
                                            //     // text: controller.categoryRepo.categories[index].hasSize
                                            //     //     ? 'Size'
                                            //     //     : null,
                                            //     text: '',
                                            //     children: [
                                            //       if (controller
                                            //           .categoryList[index].hasColor) ...[
                                            //         if (controller
                                            //             .categoryList[index].hasSize)
                                            //           TextSpan(text: ', '),
                                            //         TextSpan(text: 'Color'),
                                            //       ],
                                            //       if (controller
                                            //           .categoryList[index].hasWeight) ...[
                                            //         if (controller
                                            //                 .categoryList[index].hasSize ||
                                            //             controller
                                            //                 .categoryList[index].hasColor)
                                            //           TextSpan(text: ', '),
                                            //         TextSpan(text: 'Weight'),
                                            //       ],
                                            //       if (controller
                                            //           .categoryList[index].hasCapacity) ...[
                                            //         if (controller
                                            //                 .categoryList[index].hasSize ||
                                            //             controller
                                            //                 .categoryList[index].hasColor ||
                                            //             controller
                                            //                 .categoryList[index].hasWeight)
                                            //           TextSpan(text: ', '),
                                            //         TextSpan(text: 'Capacity'),
                                            //       ],
                                            //       if (controller
                                            //           .categoryList[index].hasType) ...[
                                            //         if (controller
                                            //                 .categoryList[index].hasSize ||
                                            //             controller
                                            //                 .categoryList[index].hasColor ||
                                            //             controller.categoryList[index]
                                            //                 .hasWeight ||
                                            //             controller.categoryList[index]
                                            //                 .hasCapacity)
                                            //           TextSpan(text: ', '),
                                            //         TextSpan(text: 'Type'),
                                            //       ],
                                            //       if (controller
                                            //           .categoryList[index].hasWarranty) ...[
                                            //         if (controller
                                            //                 .categoryList[index].hasSize ||
                                            //             controller
                                            //                 .categoryList[index].hasColor ||
                                            //             controller.categoryList[index]
                                            //                 .hasWeight ||
                                            //             controller.categoryList[index]
                                            //                 .hasCapacity ||
                                            //             controller
                                            //                 .categoryList[index].hasType)
                                            //           TextSpan(text: ', '),
                                            //         TextSpan(text: 'Warranty'),
                                            //       ],
                                            //       if (controller
                                            //           .categoryList[index].hasModel) ...[
                                            //         if (controller
                                            //                 .categoryList[index].hasSize ||
                                            //             controller
                                            //                 .categoryList[index].hasColor ||
                                            //             controller.categoryList[index]
                                            //                 .hasWeight ||
                                            //             controller.categoryList[index]
                                            //                 .hasCapacity ||
                                            //             controller
                                            //                 .categoryList[index].hasType ||
                                            //             controller.categoryList[index]
                                            //                 .hasWarranty)
                                            //           TextSpan(text: ', '),
                                            //         TextSpan(text: 'Model'),
                                            //       ],
                                            //       if (controller
                                            //           .categoryList[index].hasLowStock) ...[
                                            //         if (controller
                                            //                 .categoryList[index].hasSize ||
                                            //             controller
                                            //                 .categoryList[index].hasColor ||
                                            //             controller.categoryList[index]
                                            //                 .hasWeight ||
                                            //             controller.categoryList[index]
                                            //                 .hasCapacity ||
                                            //             controller
                                            //                 .categoryList[index].hasType ||
                                            //             controller.categoryList[index]
                                            //                 .hasWarranty ||
                                            //             controller
                                            //                 .categoryList[index].hasModel)
                                            //           TextSpan(text: ', '),
                                            //         TextSpan(text: 'Low Stock'),
                                            //       ],
                                            //       if (controller.categoryList[index]
                                            //           .hasExpireDate) ...[
                                            //         if (controller
                                            //                 .categoryList[index].hasSize ||
                                            //             controller
                                            //                 .categoryList[index].hasColor ||
                                            //             controller.categoryList[index]
                                            //                 .hasWeight ||
                                            //             controller.categoryList[index]
                                            //                 .hasCapacity ||
                                            //             controller
                                            //                 .categoryList[index].hasType ||
                                            //             controller.categoryList[index]
                                            //                 .hasWarranty ||
                                            //             controller
                                            //                 .categoryList[index].hasModel ||
                                            //             controller.categoryList[index]
                                            //                 .hasLowStock)
                                            //           TextSpan(text: ', '),
                                            //         TextSpan(text: 'Expire Date'),
                                            //       ],
                                            //     ],
                                            //   ),
                                            // )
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
                                          RSizedBox.horizontal(16),
                                          InkWell(
                                            onTap: () => Get.dialog(
                                              ShowRemoveAlert(
                                                msg:
                                                    'Are you sure you want to remove this brand?',
                                                onCancel: () => Get.close(1),
                                                onYes: () {
                                                  controller.deleteCategory(
                                                    controller.categoryRepo
                                                        .categories[index].id,
                                                  );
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
                          );
                        },
                      ),
          ),
        ),
      ),
    );
  }
}
