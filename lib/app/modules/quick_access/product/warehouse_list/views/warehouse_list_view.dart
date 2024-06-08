import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../../../core/helpers/extensions.dart';
import '../../../../../data/products/warehouse/stock_transfer_list_model.dart'
    as stlm;
import '../../../../../data/products/warehouse/warehouse_model.dart' as wm;
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../../../../widgets/empty_view.dart';
import '../../../../../widgets/generate_excel_report.dart';
import '../../../../../widgets/helper_widgets/acnoo_search_field.dart';
import '../../../parties/party_details/widgets/transaction_info.dart';
import '../controllers/warehouse_list_controller.dart';

class WarehouseListView extends StatelessWidget {
  const WarehouseListView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<WarehouseListController>(
      init: WarehouseListController(),
      builder: (controller) => LayoutBuilder(
        builder: (context, constraints) {
          // final _size = constraints.biggest;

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
                // Tabbar
                topBar: Container(
                  width: double.maxFinite,
                  decoration: BoxDecoration(color: AcnooAppColors.kbg),
                  child: TabBar(
                    controller: controller.tabController,
                    tabs: [
                      ...['Warehouse List', 'Stock Transfer'].map(
                        (label) => Tab(text: label),
                      )
                    ],
                    labelColor: AcnooAppColors.kPrimary,
                    unselectedLabelColor: AcnooAppColors.kParagraphColor,
                    labelPadding: EdgeInsets.zero,
                  ),
                ),
                child: TabBarView(
                  controller: controller.tabController,
                  children: [
                    __WarehouseList(controller: controller),
                    __StockTransferList(controller: controller),
                  ],
                ),
              ),
              floatingActionButton: controller.tabController.index == 0
                  ? null
                  : FloatingActionButton.extended(
                      label: Text('+ Add items Transfer'),
                      onPressed: () async =>
                          await Get.toNamed('/stock-transfer')?.then(
                        (_) => controller.update(),
                      ),
                    ),
            ),
          );
        },
      ),
    );
  }
}

class __WarehouseList extends StatelessWidget {
  const __WarehouseList({
    super.key,
    required this.controller,
  });
  final WarehouseListController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Warehouse SearchField
            Expanded(
              child: TextFormField(
                controller: controller.warehouseSearchController,
                decoration: InputDecoration(
                  prefixIcon: Icon(FeatherIcons.search),
                  hintText: 'Search here...',
                ),
                onChanged: (value) => controller.update(),
              ).marginOnly(right: 16.w),
            ),

            // Add Warehouse Button
            InkWell(
              onTap: () async => await Get.toNamed(
                '/add-warehouse',
                arguments: {'isEditMode': false},
              )!
                  .then((value) => controller.update()),
              child: Container(
                height: 48.w,
                width: 48.w,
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
        ).marginAll(20.w),

        // Warehouse List
        controller.isLoading.value
            ? Center(child: CircularProgressIndicator())
            : controller.warehouseRepo.warehouseList.isEmpty
                ? AcnooEmptyScreen(yourMsg: 'No Warehouse Added')
                : Expanded(
                    child: ListView.builder(
                      padding: REdgeInsets.symmetric(horizontal: 20),
                      itemCount: controller.warehouseRepo.warehouseList.length,
                      itemBuilder: (context, index) {
                        controller.foundWarehouse(
                          controller.warehouseRepo.warehouseList[index].name
                              ?.toLowerCase()
                              .contains(
                                controller.warehouseSearchController.text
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
                            onSelected: (value) async => switch (value) {
                              "transfer" => await Get.toNamed(
                                  '/stock-transfer',
                                  arguments: {
                                    "isEditMode": false,
                                  },
                                )?.then((_) => controller.update()),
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
                  )
      ],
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
        onTap: () async => Get.arguments == null
            ? await Get.toNamed(
                '/warehouse-details',
                parameters: {
                  'id': warehouse.id.toString(),
                  'name': warehouse.name ?? 'N/A',
                },
              )?.then((_) => controller.update())
            : Get.back(result: warehouse.id),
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

class __StockTransferList extends StatelessWidget {
  const __StockTransferList({
    super.key,
    required this.controller,
  });
  final WarehouseListController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // SearchField
        AcnooSearchInputField(
          decoration: const InputDecoration(),
          controller: controller.stockTransferSearchController,
          showFilterSuffix: false,
          onChanged: (value) => controller.stockTransferPaging.refresh(),
        ).marginAll(20.w),

        // Stock Transfer List
        Flexible(
          child: RefreshIndicator.adaptive(
            onRefresh: () async => await Future.sync(
              () => controller.stockTransferPaging.refresh(),
            ),
            child: PagedListView(
              pagingController: controller.stockTransferPaging,
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: const EdgeInsets.only(bottom: 80),
              builderDelegate: PagedChildBuilderDelegate<stlm.StockTransfer>(
                itemBuilder: (context, item, index) {
                  return __buildInvoiceTile(context, item);
                },
              ),
            ),
          ),
        )
      ],
    );
  }

  Widget __buildInvoiceTile(
    BuildContext context,
    stlm.StockTransfer item,
  ) {
    return Container(
      padding: REdgeInsets.fromLTRB(20, 12, 20, 12),
      decoration: BoxDecoration(
        border: const Border(
          bottom: BorderSide(color: AcnooAppColors.kLine),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              // Invoice Number
              Expanded(
                flex: 6,
                child: Text.rich(
                  TextSpan(
                    text: 'Invoice  ID: ',
                    children: [
                      if (item.invoice != null && item.prefix != null)
                        TextSpan(
                          text: "#${item.prefix}${item.invoice}",
                          style: TextStyle(
                            color: AcnooAppColors.kPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                        )
                    ],
                  ),
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AcnooAppColors.k02,
                        fontWeight: FontWeight.w500,
                        fontSize: 13,
                      ),
                ),
              ),

              // Action Buttons
              Flexible(
                flex: 2,
                child: DefaultTransactionAction(
                  dotActions: ["Edit", "Delete"]
                      .map((e) => PopupMenuItem<String>(
                          child: Text(e), value: e.toLowerCase()))
                      .toList(),
                  onSelected: (value) async => switch (value) {
                    "edit" => await Get.toNamed('/stock-transfer', arguments: {
                        "isEditMode": true,
                        "editValue": item,
                      })?.then((_) => controller.update()),
                    "delete" => _showDeletePopup(context, controller, item.id!),
                    _ => null,
                  },
                  onPrint: () async {
                    final _path = await controller.handleGeneratingInvoice(
                      item,
                    );
                    if (_path == null) {
                      return showScaffoldToast(
                        context: context,
                        message: 'Unable to generate invoice! please try again',
                      );
                    }

                    await Get.toNamed(
                      '/invoice-print-setting',
                      arguments: {'pdfPath': _path},
                    );
                  },
                  onShare: () async {
                    final _path = await controller.handleGeneratingInvoice(
                      item,
                    );
                    if (_path == null) {
                      return showScaffoldToast(
                        context: context,
                        message: 'Unable to generate invoice! please try again',
                      );
                    }

                    await Share.shareXFiles([XFile(_path)], text: 'Invoice');
                  },
                ),
              )
            ],
          ),
          const RSizedBox(height: 14),

          // Transfered Warehouses
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text.rich(
                TextSpan(
                  text: 'From\n',
                  children: [
                    TextSpan(
                      text: item.fromWarehouse?.name ?? 'In-House',
                      style: const TextStyle(
                        color: AcnooAppColors.k02,
                        fontWeight: FontWeight.w500,
                      ),
                    )
                  ],
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                        color: AcnooAppColors.kParagraphColor,
                      ),
                ),
              ),
              Text.rich(
                TextSpan(
                  text: 'To\n',
                  children: [
                    TextSpan(
                      text: item.toWarehouse?.name ?? 'In-House',
                      style: const TextStyle(
                        color: AcnooAppColors.k02,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                        color: AcnooAppColors.kParagraphColor,
                      ),
                ),
                textAlign: TextAlign.end,
              ),
            ],
          ),
          const RSizedBox(height: 14),

          // Calculation Amounts
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Total Quantity
              Text.rich(
                TextSpan(
                  text: 'Total Qty\n',
                  children: [
                    TextSpan(
                      text: (item.quantity ?? 0).addCommaSeparator,
                      style: const TextStyle(
                        color: AcnooAppColors.k02,
                        fontWeight: FontWeight.w500,
                      ),
                    )
                  ],
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                        color: AcnooAppColors.kParagraphColor,
                      ),
                ),
              ),

              // Total Free Qty
              Text.rich(
                TextSpan(
                  text: 'Free Qty\n',
                  children: [
                    TextSpan(
                      text: (item.freeQuantity ?? 0).addCommaSeparator,
                      style: const TextStyle(
                        color: AcnooAppColors.k02,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                        color: AcnooAppColors.kParagraphColor,
                      ),
                ),
                textAlign: TextAlign.center,
              ),

              // Total Stock Value
              Text.rich(
                TextSpan(
                  text: 'Stock Value\n',
                  children: [
                    TextSpan(
                      text:
                          "${AcnooUtils.businessCurrency}${(item.amount ?? 0).addCommaSeparator}",
                      style: const TextStyle(
                        color: AcnooAppColors.k02,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                        color: AcnooAppColors.kParagraphColor,
                      ),
                ),
                textAlign: TextAlign.end,
              ),
            ],
          )
        ],
      ),
    );
  }

  void _showDeletePopup(
    BuildContext context,
    WarehouseListController controller,
    int transferId, {
    int close = 1,
  }) =>
      showDialog(
        context: context,
        builder: (popupContext) => ShowRemoveAlert(
          msg: 'Are you sure you want to remove this brand?',
          onCancel: () => Navigator.pop(popupContext),
          onYes: () async {
            await controller
                .deleteStockTransfer(transferId, close: close)
                .then((_) => controller.update());
          },
        ),
      );
}
