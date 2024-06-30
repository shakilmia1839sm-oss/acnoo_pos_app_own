import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:electronics_pos/services/language/lang_keys.dart';
import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';

import '../../../../../widgets/constants.dart';
import '../../../../../widgets/empty_view.dart';
import '../controllers/product_brand_model_list_controller.dart';

class ProductBrandModelListView extends StatelessWidget {
  const ProductBrandModelListView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProductBrandModelListController>(
      builder: (controller) => Scaffold(
        appBar: AppBar(title: Text(LangKeys.brandModelList.tr)),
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
                      hintText: LangKeys.searchHere.tr,
                    ),
                    onChanged: (value) => controller.update(),
                  ),
                ),
                RSizedBox(width: 16),
                InkWell(
                  onTap: () async => await Get.toNamed(
                    '/add-product-brand-model',
                    arguments: {'isEditMode': false},
                  )?.then(
                    (value) => controller.update(),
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
          child: controller.isLoading.value
              ? Center(child: CircularProgressIndicator())
              : controller.brandModelRepo.productBrandModels.isEmpty
                  ? AcnooEmptyScreen(
                      yourMsg: LangKeys.noBrandModelAddedYet.tr,
                    )
                  : ListView.builder(
                      keyboardDismissBehavior:
                          ScrollViewKeyboardDismissBehavior.onDrag,
                      itemCount:
                          controller.brandModelRepo.productBrandModels.length,
                      itemBuilder: (context, index) {
                        controller.foundModel(
                          controller
                              .brandModelRepo.productBrandModels[index].name
                              ?.toLowerCase()
                              .contains(
                                controller.searchController.text.toLowerCase(),
                              ),
                        );
                        final model =
                            controller.brandModelRepo.productBrandModels[index];

                        return Visibility(
                          visible: controller.foundModel.value,
                          child: InkWell(
                            onTap: () => Get.arguments == null
                                ? null
                                : Get.back(result: {
                                    "selectedBrand": model.brandId,
                                    "selectedModel": model.id,
                                  }),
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
                                  Text.rich(
                                    TextSpan(
                                      text: "${model.name ?? ''}\n",
                                      children: [
                                        TextSpan(
                                          text: model.brand?.name,
                                          style: AcnooTextStyle.kSubtitleText
                                              .copyWith(
                                            fontSize: 14.spMax,
                                            color:
                                                AcnooAppColors.kParagraphColor,
                                          ),
                                        ),
                                      ],
                                    ),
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
                                          '/add-product-brand-model',
                                          arguments: {
                                            'isEditMode': true,
                                            'editValue': model,
                                          },
                                        )?.then(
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
                                                LangKeys.areYouSureYouWantToDeleteThisBrand.tr,
                                            onCancel: () => Get.close(1),
                                            onYes: () {
                                              controller.deleteBrandModel(
                                                model.id!,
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
                        );
                      },
                    ),
        ),
      ),
    );
  }
}
