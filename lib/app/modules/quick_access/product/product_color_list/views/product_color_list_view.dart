import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:iconly/iconly.dart';

import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../../../../widgets/empty_view.dart';
import '../controllers/product_color_list_controller.dart';

class ProductColorListView extends StatelessWidget {
  const ProductColorListView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProductColorListController>(
      init: ProductColorListController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(title: Text('Color')),
        body: AcnooScaffoldContainer(
          topBar: Padding(
            padding: REdgeInsets.all(24),
            child: Row(
              children: [
                Expanded(
                  child: TextFormField(
                    decoration: InputDecoration(
                      prefixIcon: Icon(FeatherIcons.search),
                      hintText: 'Search here...',
                    ),
                  ),
                ),
                RSizedBox(width: 16),
                InkWell(
                  onTap: () async => await Get.toNamed(
                    '/add-new-product-color',
                    arguments: {'isEditMode': false},
                  )!
                      .then(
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
          child: Obx(
            () => controller.isLoading.value
                ? Center(child: CircularProgressIndicator())
                : controller.productColorRepo.productColor.value.isEmpty
                    ? AcnooEmptyScreen(
                        yourMsg: 'No Brand Added Yet',
                      )
                    : ListView.builder(
                        itemCount: controller
                            .productColorRepo.productColor.value.length,
                        itemBuilder: (context, index) => Container(
                          padding: REdgeInsets.fromLTRB(24, 16, 22, 16),
                          decoration: BoxDecoration(
                            border: Border(
                              bottom: BorderSide(color: AcnooAppColors.kLine),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                controller.productColorRepo.productColor[index]
                                        .name ??
                                    'N/A',
                                style: AcnooTextStyle.kSubtitleText.copyWith(
                                  fontSize: 16.spMax,
                                  color: AcnooAppColors.k02,
                                ),
                              ),
                              Row(
                                children: [
                                  InkWell(
                                    onTap: () async => await Get.toNamed(
                                      '/add-new-product-color',
                                      arguments: {
                                        'isEditMode': true,
                                        'editValue': controller.productColorRepo
                                            .productColor.value[index],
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
                                          controller.deleteColor(
                                            controller.productColorRepo
                                                .productColor[index].id!,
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
        ),
      ),
    );
  }
}
