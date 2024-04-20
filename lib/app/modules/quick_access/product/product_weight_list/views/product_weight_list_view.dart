import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'package:get/get.dart';
import 'package:iconly/iconly.dart';

import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../../../../widgets/empty_view.dart';
import '../controllers/product_weight_list_controller.dart';

class ProductWeightListView extends StatelessWidget {
  const ProductWeightListView({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProductWeightListController>(
      builder: (controller) => Scaffold(
        appBar: AppBar(title: const Text('Weight')),
        body: AcnooScaffoldContainer(
          topBar: Padding(
            padding: const EdgeInsets.all(20),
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
                const Gap(16),
                InkWell(
                  onTap: () async => await Get.toNamed(
                    '/add-product-weight',
                    arguments: {'isEditMode': false},
                  )?.then(
                    (value) => controller.update(),
                  ),
                  child: Container(
                    height: 50,
                    width: 50,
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
              : controller.productWeightRepo.productWeights.isEmpty
                  ? AcnooEmptyScreen(yourMsg: 'No Weight Added Yet')
                  : ListView.builder(
                      keyboardDismissBehavior:
                          ScrollViewKeyboardDismissBehavior.onDrag,
                      itemCount:
                          controller.productWeightRepo.productWeights.length,
                      itemBuilder: (context, index) {
                        controller.foundWeight(
                          controller
                              .productWeightRepo.productWeights[index].name
                              ?.toLowerCase()
                              .contains(
                                controller.searchController.text.toLowerCase(),
                              ),
                        );
                        final _pWeight =
                            controller.productWeightRepo.productWeights[index];

                        return Visibility(
                          visible: controller.foundWeight.value,
                          child: InkWell(
                            onTap: () => Get.arguments == null
                                ? null
                                : Get.back(result: _pWeight.id),
                            child: Container(
                              padding:
                                  const EdgeInsets.fromLTRB(20, 16, 20, 16),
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
                                    _pWeight.name ?? '',
                                    style:
                                        AcnooTextStyle.kSubtitleText.copyWith(
                                      fontSize: 16,
                                      color: AcnooAppColors.k02,
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      InkWell(
                                        onTap: () async => await Get.toNamed(
                                          '/add-product-weight',
                                          arguments: {
                                            'isEditMode': true,
                                            'editValue': _pWeight,
                                          },
                                        )?.then(
                                          (value) => controller.update(),
                                        ),
                                        child: Icon(
                                          IconlyLight.edit,
                                          size: 20,
                                          color: AcnooAppColors.k09,
                                        ),
                                      ),
                                      const Gap(16),
                                      InkWell(
                                        onTap: () => Get.dialog(
                                          ShowRemoveAlert(
                                            msg:
                                                'Are you sure you want to remove this Weight?',
                                            onCancel: () => Get.close(1),
                                            onYes: () async {
                                              await controller
                                                  .deleteWeight(_pWeight.id)
                                                  .then(
                                                    (_) => controller.update(),
                                                  );
                                            },
                                          ),
                                        ),
                                        child: Icon(
                                          IconlyLight.delete,
                                          size: 20,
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
