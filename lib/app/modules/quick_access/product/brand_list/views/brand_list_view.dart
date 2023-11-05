import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:electronics_pos/app/widgets/empty_view.dart';
import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:iconly/iconly.dart';

import '../../../../../widgets/constants.dart';
import '../controllers/brand_list_controller.dart';

class BrandListView extends StatelessWidget {
  const BrandListView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Brand List')),
      body: GetBuilder<BrandListController>(
        init: BrandListController(),
        builder: (controller) {
          return AcnooScaffoldContainer(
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
                      '/add-brand',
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
                  : controller.brandsRepo.brands.isEmpty
                      ? AcnooEmptyScreen(
                          yourMsg: 'No Brand Added Yet',
                        )
                      : ListView.builder(
                          itemCount: controller.brandsRepo.brands.length,
                          itemBuilder: (context, index) {
                            controller.foundBrand(
                              controller.brandsRepo.brands[index].name
                                  .toLowerCase()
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
                                      bottom: BorderSide(
                                          color: AcnooAppColors.kLine),
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        brand.name,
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
                                                    'Are you sure you want to remove this brand?',
                                                onCancel: () => Get.close(1),
                                                onYes: () {
                                                  controller.deleteBrand(
                                                    brand.id,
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
          );
        },
      ),
    );
  }
}
