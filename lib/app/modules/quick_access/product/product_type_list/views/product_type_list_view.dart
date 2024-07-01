import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';

import '../../../../../../services/language/lang_keys.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../../../../widgets/empty_view.dart';
import '../controllers/product_type_list_controller.dart';

class ProductTypeListView extends StatelessWidget {
  const ProductTypeListView({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProductTypeListController>(
      init: ProductTypeListController(),
      builder: (controller) => LayoutBuilder(
        builder: (context, constraints) {
          // final _size = constraints.biggest;

          return GestureDetector(
            onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
            child: Scaffold(
              appBar: AppBar(title: Text(LangKeys.typeList.tr)),
              body: AcnooScaffoldContainer(
                topBar: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Size SearchField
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

                    // Add Size Button
                    InkWell(
                      onTap: () async => await Get.toNamed(
                        '/add-product-type',
                        arguments: {'isEditMode': false},
                      )?.then((value) => controller.update()),
                      child: Container(
                        height: 48,
                        width: 48,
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
                    : controller.productTypeRepo.productTypes.isEmpty
                        ? AcnooEmptyScreen(yourMsg: LangKeys.noProductTypeAddedYet.tr)
                        : ListView.builder(
                            keyboardDismissBehavior:
                                ScrollViewKeyboardDismissBehavior.onDrag,
                            itemCount:
                                controller.productTypeRepo.productTypes.length,
                            itemBuilder: (context, index) {
                              controller.foundType(
                                controller
                                    .productTypeRepo.productTypes[index].name
                                    ?.toLowerCase()
                                    .contains(
                                      controller.searchController.text
                                          .toLowerCase(),
                                    ),
                              );
                              final _pType = controller
                                  .productTypeRepo.productTypes[index];

                              return Visibility(
                                visible: controller.foundType.value,
                                child: InkWell(
                                  onTap: () => Get.arguments == null
                                      ? null
                                      : Get.back(result: _pType.id),
                                  child: Container(
                                    padding:
                                        REdgeInsets.fromLTRB(24, 16, 22, 16),
                                    decoration: BoxDecoration(
                                      border: Border(
                                        bottom: BorderSide(
                                            color: AcnooAppColors.kLine),
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          _pType.name ?? 'N/A',
                                          style: AcnooTextStyle.kSubtitleText
                                              .copyWith(
                                            fontSize: 16.spMax,
                                            color: AcnooAppColors.k02,
                                          ),
                                        ),
                                        Row(
                                          children: [
                                            InkWell(
                                              onTap: () async =>
                                                  await Get.toNamed(
                                                '/add-product-type',
                                                arguments: {
                                                  'isEditMode': true,
                                                  'editValue': _pType,
                                                },
                                              )?.then(
                                                (_) => controller.update(),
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
                                                      LangKeys.areYouSureYouWantToRemoveThisProductType.tr,
                                                  onCancel: () => Get.close(1),
                                                  onYes: () async {
                                                    await controller
                                                        .deleteType(_pType.id)
                                                        .then((_) => controller
                                                            .update());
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
          );
        },
      ),
    );
  }
}
