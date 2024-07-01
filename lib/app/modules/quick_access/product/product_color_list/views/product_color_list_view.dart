import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';

import '../../../../../../services/language/lang_keys.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../../../../widgets/empty_view.dart';
import '../controllers/product_color_list_controller.dart';

class ProductColorListView extends StatelessWidget {
  const ProductColorListView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProductColorListController>(
      init: ProductColorListController(),
      builder: (controller) => LayoutBuilder(
        builder: (context, constraints) {
          // final _size = constraints.biggest;

          return GestureDetector(
            onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
            child: Scaffold(
              appBar: AppBar(title: Text(LangKeys.colorList.tr)),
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
                        '/add-new-product-color',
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
                    : controller.productColorRepo.productColor.isEmpty
                        ? AcnooEmptyScreen(yourMsg: LangKeys.noColorAddedYet.tr)
                        : ListView.builder(
                            keyboardDismissBehavior:
                                ScrollViewKeyboardDismissBehavior.onDrag,
                            itemCount:
                                controller.productColorRepo.productColor.length,
                            itemBuilder: (context, index) {
                              controller.foundColor(
                                controller
                                    .productColorRepo.productColor[index].name
                                    ?.toLowerCase()
                                    .contains(
                                      controller.searchController.text
                                          .toLowerCase(),
                                    ),
                              );
                              final _pColor = controller
                                  .productColorRepo.productColor[index];

                              final _hex = int.tryParse(
                                _pColor.hexCode ?? '',
                                radix: 16,
                              );
                              final _color = Color(0xff000000 + (_hex ?? 0));
                              return Visibility(
                                visible: controller.foundColor.value,
                                child: InkWell(
                                  onTap: () => Get.arguments == null
                                      ? null
                                      : Get.back(result: _pColor.id),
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
                                        Row(
                                          children: [
                                            if (_hex != null)
                                              Container(
                                                height: 18.h,
                                                width: 18.h,
                                                color: _color,
                                              ).marginOnly(right: 6.w),
                                            Text(
                                              _pColor.name ?? 'N/A',
                                              style: AcnooTextStyle
                                                  .kSubtitleText
                                                  .copyWith(
                                                fontSize: 16.spMax,
                                                color: AcnooAppColors.k02,
                                              ),
                                            ),
                                          ],
                                        ),
                                        Row(
                                          children: [
                                            InkWell(
                                              onTap: () async =>
                                                  await Get.toNamed(
                                                '/add-new-product-color',
                                                arguments: {
                                                  'isEditMode': true,
                                                  'editValue': _pColor,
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
                                                      LangKeys.areYouSureYouWantToRemoveThisColor.tr,
                                                  onCancel: () => Get.close(1),
                                                  onYes: () async {
                                                    await controller
                                                        .deleteColor(_pColor.id)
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
