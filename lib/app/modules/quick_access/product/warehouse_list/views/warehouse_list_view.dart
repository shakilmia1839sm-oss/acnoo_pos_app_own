import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../../../core/helpers/extensions.dart';
import '../../../../../data/products/warehouse/warehouse_model.dart' as wm;
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../../../../widgets/empty_view.dart';
import '../../../../../widgets/generate_excel_report.dart';
import '../controllers/warehouse_list_controller.dart';

class WarehouseListView extends StatelessWidget {
  const WarehouseListView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<WarehouseListController>(
      init: WarehouseListController(),
      builder: (controller) => LayoutBuilder(
        builder: (context, constraints) {
          final _size = constraints.biggest;

          return GestureDetector(
            onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
            child: Scaffold(
              appBar: AppBar(
                title: const Text('Warehouse'),
                actions: [
                  Padding(
                    padding:
                        REdgeInsets.symmetric(horizontal: 20, vertical: 16),
                    child: Row(
                      children: [
                        InkWell(
                          onTap: () async {
                            var data = await GenerateExcelReport
                                .generateWarehouseReport(
                              controller.warehouseRepo.warehouseList,
                            );
                            await Share.shareXFiles(
                              [XFile(data)],
                              text: 'Warehouse Report Report',
                            );
                          },
                          child: Container(
                            height: 30.h,
                            width: 30.h,
                            padding: REdgeInsets.all(5),
                            decoration: BoxDecoration(
                              // color: AcnooAppColors.kWhite.withOpacity(0.22),
                              border: Border.all(
                                color: AcnooAppColors.kWhite,
                                width: 1.2,
                                strokeAlign: BorderSide.strokeAlignOutside,
                              ),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Image.asset(
                              'assets/images/acnoo_assets/sheet_icon.png',
                            ),
                          ),
                        ),
                        RSizedBox.horizontal(16),
                        InkWell(
                          onTap: controller.getPdfWarehouseReport,
                          child: Container(
                            height: 30.h,
                            width: 30.h,
                            padding: REdgeInsets.all(5),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: AcnooAppColors.kWhite,
                                width: 1.2,
                                strokeAlign: BorderSide.strokeAlignOutside,
                              ),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Image.asset(
                                'assets/images/acnoo_assets/pdf_icon.png'),
                          ),
                        ),

                        /*
                  RSizedBox.horizontal(16),
                  InkWell(
                    child: Container(
                      height: 30.h,
                      width: 30.h,
                      padding: REdgeInsets.all(5),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: AcnooAppColors.kWhite,
                          width: 1.2,
                          strokeAlign: BorderSide.strokeAlignOutside,
                        ),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Image.asset(
                          'assets/images/acnoo_assets/printer_icon.png'),
                    ),
                  */
                      ],
                    ),
                  ),
                ],
              ),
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
                          hintText: 'Search here...',
                        ),
                        onChanged: (value) => controller.update(),
                      ).marginOnly(right: 16.fWidth(_size)),
                    ),

                    // Add Warehouse Button
                    InkWell(
                      onTap: () async => await Get.toNamed(
                        '/add-warehouse',
                        arguments: {'isEditMode': false},
                      )!
                          .then((value) => controller.update()),
                      child: Container(
                        height: 48.fWidth(_size),
                        width: 48.fWidth(_size),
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
                ).marginAll(20.fWidth(_size)),
                child: controller.isLoading.value
                    ? Center(child: CircularProgressIndicator())
                    : controller.warehouseRepo.warehouseList.isEmpty
                        ? AcnooEmptyScreen(yourMsg: 'No Warehouse Added')
                        : ListView.builder(
                            padding: EdgeInsets.symmetric(
                              horizontal: 20.fWidth(_size),
                            ),
                            itemCount:
                                controller.warehouseRepo.warehouseList.length,
                            itemBuilder: (context, index) {
                              controller.foundWarehouse(
                                controller
                                    .warehouseRepo.warehouseList[index].name
                                    ?.toLowerCase()
                                    .contains(
                                      controller.searchController.text
                                          .toLowerCase(),
                                    ),
                              );
                              final _warehouse =
                                  controller.warehouseRepo.warehouseList[index];
                              return Visibility(
                                visible: controller.foundWarehouse.value,
                                child: __buildWarehouseTile(
                                  context,
                                  _warehouse,
                                  actions: {
                                    "transfer": "Items Transfer",
                                    "reports": "Reports",
                                    "details": "View Details",
                                    "edit": "Edit",
                                    "delete": "Delete",
                                  },
                                  onSelected: (value) => switch (value) {
                                    "transfer" => Get.toNamed(
                                        '/stock-transfer',
                                        arguments: {
                                          "isEditMode": false,
                                        },
                                      ),
                                    "details" => __showDetails(
                                        context,
                                        _warehouse,
                                        controller,
                                      ),
                                    "edit" => __handleEdit(
                                        controller,
                                        _warehouse,
                                      ),
                                    "delete" => __showDeletePopup(
                                        context,
                                        controller,
                                        _warehouse.id!,
                                      ),
                                    _ => null,
                                  },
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

  Widget __buildWarehouseTile(
    BuildContext context,
    wm.Warehouse warehouse, {
    required Map<String, String> actions,
    void Function(String value)? onSelected,
  }) {
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AcnooAppColors.kLine),
        ),
      ),
      child: ListTile(
        onTap: () =>
            Get.arguments == null ? null : Get.back(result: warehouse.id),
        contentPadding: EdgeInsets.zero,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${warehouse.name ?? 'N/A'}',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
            ),
            Text(
              'Stock Value',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AcnooAppColors.kParagraphColor,
                  ),
            )
          ],
        ),
        subtitle: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Product: ${(warehouse.totalProduct ?? 0).addCommaSeparator}',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AcnooAppColors.kParagraphColor,
                  ),
            ),
            Text(
              "${AcnooUtils.businessCurrency}${(warehouse.purchaseProductValue ?? 0).addCommaSeparator}",
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(),
            )
          ],
        ),
        trailing: PopupMenuButton(
          child: Icon(
            MdiIcons.dotsVertical,
            color: AcnooAppColors.k03,
            size: 24,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
          ),
          itemBuilder: (context) => actions.entries
              .map((e) => PopupMenuItem(
                    child: Text(e.value),
                    value: e.key,
                    textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                          fontWeight: FontWeight.normal,
                        ),
                  ))
              .toList(),
          onSelected: onSelected,
        ),
      ),
    );
  }

  void __showDetails(
    BuildContext context,
    wm.Warehouse warehouse,
    WarehouseListController controller,
  ) =>
      showModalBottomSheet(
        context: context,
        builder: (modalContext) => __buildBottomModal(
          modalContext,
          warehouse,
          onDelete: () => __showDeletePopup(
            context,
            controller,
            warehouse.id!,
            close: 2,
          ),
          onEdit: () {
            Navigator.pop(modalContext);
            __handleEdit(controller, warehouse);
          },
        ),
        isScrollControlled: true,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(30),
          ),
        ),
      );

  Future<void> __handleEdit(
    WarehouseListController controller,
    wm.Warehouse warehouse,
  ) async =>
      await Get.toNamed(
        '/add-warehouse',
        arguments: {
          'isEditMode': true,
          'editWarehouseValue': warehouse,
        },
      )?.then((value) => controller.update());

  void __showDeletePopup(
    BuildContext context,
    WarehouseListController controller,
    int warehouseId, {
    int close = 1,
  }) =>
      showDialog(
        context: context,
        builder: (popupContext) => ShowRemoveAlert(
          msg: 'Are you sure you want to remove this brand?',
          onCancel: () => Navigator.pop(popupContext),
          onYes: () async {
            await controller.deleteWarehouse(warehouseId, close: close).then(
                  (_) => controller.update(),
                );
          },
        ),
      );

  Widget __buildBottomModal(
    BuildContext context,
    wm.Warehouse warehouse, {
    required void Function() onDelete,
    required void Function() onEdit,
  }) {
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(color: AcnooAppColors.kLine),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'View Details',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(Icons.close),
                  visualDensity: VisualDensity(horizontal: -4, vertical: -4),
                )
              ],
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: {
              "Name": warehouse.name,
              "Phone Number": warehouse.phone,
              "Email": warehouse.email,
              "Address": warehouse.address,
              "State": warehouse.city,
              "Zip Code": warehouse.zipCode,
              "Product": (warehouse.totalProduct ?? 0).addCommaSeparator,
              "Stock value":
                  "${AcnooUtils.businessCurrency}${(warehouse.purchaseProductValue ?? 0).addCommaSeparator}",
              "Status": warehouse.status == 1 ? 'Active' : 'Inactive',
              "Note": null,
            }
                .entries
                .map(
                  (e) => AcnooInfoRow(
                    key: ValueKey(e.key),
                    title: e.key,
                    value: e.value != null ? e.value : "N/A",
                    valueTextStyle:
                        Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: switch (e.key.trim().toLowerCase()) {
                                'name' => AcnooAppColors.kPrimary,
                                'status' => e.value == 'Active'
                                    ? AcnooAppColors.k09
                                    : AcnooAppColors.k05,
                                _ => null,
                              },
                            ),
                    onTap: switch (e.key.trim().toLowerCase()) {
                      'name' => () {
                          Navigator.pop(context);
                          Get.toNamed(
                            '/warehouse-details',
                            parameters: {
                              'id': warehouse.id.toString(),
                              'name': warehouse.name ?? 'N/A',
                            },
                          );
                        },
                      _ => null,
                    },
                  ),
                )
                .toList(),
          ).marginSymmetric(horizontal: 20, vertical: 12),

          // Action Buttons
          Row(
            children: [
              Expanded(
                child: TextButton(
                  onPressed: onDelete,
                  child: Text('Delete'),
                  style: AcnooButtonStyle.kTertiaryButton,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: TextButton(
                  onPressed: onEdit,
                  child: Text('Edit'),
                  style: AcnooButtonStyle.kPrimaryTextButton,
                ),
              )
            ],
          ).marginSymmetric(horizontal: 20, vertical: 16)
        ],
      ),
    );
  }
}
