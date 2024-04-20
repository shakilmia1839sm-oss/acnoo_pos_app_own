import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';

import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../../../../widgets/empty_view.dart';
import '../controllers/product_capacity_list_controller.dart';

class ProductCapacityListView extends StatelessWidget {
  const ProductCapacityListView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProductCapacityListController>(
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: const Text('Capacity'),
        ),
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
                    '/add-product-capacity',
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
              : controller.productCapacityRepo.productCapacitys.isEmpty
                  ? AcnooEmptyScreen(
                      yourMsg: 'No Capacity Added Yet',
                    )
                  : ListView.builder(
                      keyboardDismissBehavior:
                          ScrollViewKeyboardDismissBehavior.onDrag,
                      itemCount: controller
                          .productCapacityRepo.productCapacitys.length,
                      itemBuilder: (context, index) {
                        controller.foundCapacity(
                          controller
                              .productCapacityRepo.productCapacitys[index].name
                              ?.toLowerCase()
                              .contains(
                                controller.searchController.text.toLowerCase(),
                              ),
                        );
                        final _pCapacity = controller
                            .productCapacityRepo.productCapacitys[index];

                        return Visibility(
                          visible: controller.foundCapacity.value,
                          child: InkWell(
                            onTap: () => Get.arguments == null
                                ? null
                                : Get.back(result: _pCapacity.id),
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
                                    _pCapacity.name ?? '',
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
                                          '/add-product-capacity',
                                          arguments: {
                                            'isEditMode': true,
                                            'editValue': _pCapacity,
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
                                                'Are you sure you want to remove this capacity?',
                                            onCancel: () => Get.close(1),
                                            onYes: () async {
                                              await controller
                                                  .deleteCapacity(_pCapacity.id)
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
