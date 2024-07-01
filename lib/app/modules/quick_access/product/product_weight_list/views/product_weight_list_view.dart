import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';

import '../../../../../../services/language/lang_keys.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../../../../widgets/empty_view.dart';
import '../controllers/product_weight_list_controller.dart';

class ProductWeightListView extends StatelessWidget {
  const ProductWeightListView({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProductWeightListController>(
      init: ProductWeightListController(),
      builder: (controller) => LayoutBuilder(
        builder: (context, constraints) {
          // final _size = constraints.biggest;

          return GestureDetector(
            onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
            child: Scaffold(
              appBar: AppBar(title: Text(LangKeys.weightList.tr)),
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
                        '/add-product-weight',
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
                    : controller.productWeightRepo.productWeights.isEmpty
                        ? AcnooEmptyScreen(yourMsg: LangKeys.noWeightAddedYet.tr)
                        : ListView.builder(
                            keyboardDismissBehavior:
                                ScrollViewKeyboardDismissBehavior.onDrag,
                            itemCount: controller
                                .productWeightRepo.productWeights.length,
                            itemBuilder: (context, index) {
                              controller.foundWeight(
                                controller.productWeightRepo
                                    .productWeights[index].name
                                    ?.toLowerCase()
                                    .contains(
                                      controller.searchController.text
                                          .toLowerCase(),
                                    ),
                              );
                              final _pWeight = controller
                                  .productWeightRepo.productWeights[index];

                              return Visibility(
                                visible: controller.foundWeight.value,
                                child: InkWell(
                                  onTap: () => Get.arguments == null
                                      ? null
                                      : Get.back(result: _pWeight.id),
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
                                          _pWeight.name ?? 'N/A',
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
                                                '/add-product-weight',
                                                arguments: {
                                                  'isEditMode': true,
                                                  'editValue': _pWeight,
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
                                                      LangKeys.areYouSureYouWantToRemoveThisWeight.tr,
                                                  onCancel: () => Get.close(1),
                                                  onYes: () async {
                                                    await controller
                                                        .deleteWeight(
                                                            _pWeight.id)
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
