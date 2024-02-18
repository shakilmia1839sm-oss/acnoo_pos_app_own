import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:iconly/iconly.dart';

import '../../../../../widgets/constants.dart';
import '../../../../../widgets/empty_view.dart';
import '../controllers/warehouse_list_controller.dart';

class WarehouseListView extends StatelessWidget {
  const WarehouseListView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<WarehouseListController>(
      init: WarehouseListController(),
      builder: (controller) => GestureDetector(
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: Scaffold(
          appBar: AppBar(
            title: Text('Warehouse'),
          ),
          body: AcnooScaffoldContainer(
            //Search Field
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
                      '/add-warehouse',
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
                : controller.warehouseRepo.warehouseList.isEmpty
                    ? AcnooEmptyScreen(
                        yourMsg: 'No Warehouse Added',
                      )
                    : ListView.builder(
                        keyboardDismissBehavior:
                            ScrollViewKeyboardDismissBehavior.onDrag,
                        padding: REdgeInsets.symmetric(horizontal: 20),
                        itemCount:
                            controller.warehouseRepo.warehouseList.length,
                        itemBuilder: (context, index) {
                          controller.foundWarehouse(
                            controller.warehouseRepo.warehouseList[index].name
                                ?.toLowerCase()
                                .contains(
                                  controller.searchController.text
                                      .toLowerCase(),
                                ),
                          );
                          final warehouse =
                              controller.warehouseRepo.warehouseList[index];

                          return Visibility(
                            visible: controller.foundWarehouse.value,
                            child: Padding(
                              padding: REdgeInsets.only(bottom: 6),
                              child: InkWell(
                                onTap: () => Get.arguments == null
                                    ? null
                                    : Get.back(result: warehouse.id),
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
                                            //Warehouse Title
                                            Text(
                                              warehouse.name ?? 'N/A',
                                              style: AcnooTextStyle
                                                  .kSubtitleText
                                                  .copyWith(
                                                fontSize: 16.spMax,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                            RSizedBox.vertical(4),
                                          ],
                                        ),
                                      ),
                                      Row(
                                        children: [
                                          InkWell(
                                            onTap: () async =>
                                                await Get.toNamed(
                                              '/add-warehouse',
                                              arguments: {
                                                'isEditMode': true,
                                                'editWarehouseValue': warehouse,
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
                                                    'Are you sure you want to remove this brand?',
                                                onCancel: () => Get.close(1),
                                                onYes: () {
                                                  controller.deleteWarehouse(
                                                    warehouse.id!,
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
