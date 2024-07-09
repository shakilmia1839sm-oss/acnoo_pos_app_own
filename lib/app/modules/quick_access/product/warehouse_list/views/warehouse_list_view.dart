import 'package:flutter/material.dart';

import 'package:feather_icons/feather_icons.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../../../core/helpers/extensions.dart';
import '../../../../../../services/language/lang_keys.dart';
import '../../../../../data/products/warehouse/stock_transfer_list_model.dart'
    as stlm;
import '../../../../../data/products/warehouse/warehouse_model.dart' as wm;
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../../../../widgets/empty_view.dart';
import '../../../../../widgets/helper_widgets/acnoo_search_field.dart';
import '../../../parties/party_details/widgets/transaction_info.dart';
import '../controllers/warehouse_list_controller.dart';

class WarehouseListView extends StatelessWidget {
  const WarehouseListView({super.key});

  @override
  Widget build(BuildContext context) {
    final _screenXPadding = AcnooGlobalSpacing.screeXPadding;
    final _screenYPadding = AcnooGlobalSpacing.screeYPadding;
    return GetBuilder<WarehouseListController>(
      init: WarehouseListController(),
      builder: (controller) => GestureDetector(
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: Scaffold(
          appBar: AppBar(
            title: Text(LangKeys.wareHouse.tr),
            actions: [
              Padding(
                padding: REdgeInsets.symmetric(
                  horizontal: _screenXPadding,
                  vertical: _screenYPadding,
                ),
                child: Row(
                  children: [
                    ReportGenBtn.excelIcon(
                      onTap: controller.getWarehouseReportExcel,
                    ),
                    const RSizedBox(width: 16),
                    ReportGenBtn.pdfIcon(
                      onTap: controller.getPdfWarehouseReport,
                    ),

                    /*
                        const RSizedBox(width: 16),
                        ReportGenBtn.printerIcon()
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
                  ...[LangKeys.wareHouseList.tr, LangKeys.stockTransfer.tr].map(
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
                  label: Text('+ ${LangKeys.addItemTransfer.tr}'),
                  onPressed: () async =>
                      await Get.toNamed('/stock-transfer')?.then(
                    (_) => controller.update(),
                  ),
                ),
        ),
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
    final _screenXPadding = AcnooGlobalSpacing.screeXPadding;
    final _screenYPadding = AcnooGlobalSpacing.screeYPadding;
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
                  hintText: LangKeys.searchHere.tr,
                ),
                onChanged: (value) => controller.update(),
              ).marginOnly(right: 12.w),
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
        ).marginSymmetric(
          horizontal: _screenXPadding.w,
          vertical: _screenYPadding.h,
        ),

        // Warehouse List
        controller.isLoading.value
            ? const Center(child: CircularProgressIndicator())
            : controller.warehouseRepo.warehouseList.isEmpty
                ? AcnooEmptyScreen(yourMsg: LangKeys.noWarehouseAdded.tr)
                : Expanded(
                    child: ListView.builder(
                      padding: REdgeInsets.symmetric(
                        horizontal: _screenXPadding,
                      ),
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
                              "transfer": LangKeys.itemsTransfer.tr,
                              "reports": LangKeys.reports.tr,
                              "details": LangKeys.viewDetails.tr,
                              "edit": LangKeys.edit.tr,
                              "delete": LangKeys.delete.tr,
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
            : Get.back(closeOverlays: true, result: warehouse.id),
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
              LangKeys.stockValue.tr,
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
              '${LangKeys.product.tr}: ${(warehouse.totalProduct ?? 0).addCommaSeparator}',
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
          msg: LangKeys.areYouSureYouWantToDeleteThisWarehouse.tr,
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
                  LangKeys.viewDetails.tr,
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
              LangKeys.name.tr: warehouse.name,
              LangKeys.phoneNumber.tr: warehouse.phone,
              LangKeys.email.tr: warehouse.email,
              LangKeys.address.tr: warehouse.address,
              LangKeys.state.tr: warehouse.city,
              LangKeys.zipCode.tr: warehouse.zipCode,
              LangKeys.product.tr:
                  (warehouse.totalProduct ?? 0).addCommaSeparator,
              LangKeys.stockValue.tr:
                  "${AcnooUtils.businessCurrency}${(warehouse.purchaseProductValue ?? 0).addCommaSeparator}",
              LangKeys.status.tr: warehouse.status == 1
                  ? LangKeys.active.tr
                  : LangKeys.inActive.tr,
              LangKeys.note.tr: null,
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
                  child: Text(LangKeys.delete.tr),
                  style: AcnooButtonStyle.kTertiaryButton,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: TextButton(
                  onPressed: onEdit,
                  child: Text(LangKeys.edit.tr),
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
    final _screenXPadding = AcnooGlobalSpacing.screeXPadding;
    final _screenYPadding = AcnooGlobalSpacing.screeYPadding;
    return Column(
      children: [
        // SearchField
        AcnooSearchInputField(
          decoration: const InputDecoration(),
          controller: controller.stockTransferSearchController,
          showFilterSuffix: false,
          onChanged: (value) => controller.stockTransferPaging.refresh(),
        ).marginSymmetric(
          horizontal: _screenXPadding.w,
          vertical: _screenYPadding.h,
        ),

        // Stock Transfer List
        Flexible(
          child: RefreshIndicator.adaptive(
            onRefresh: () async => await Future.sync(
              () => controller.stockTransferPaging.refresh(),
            ),
            child: PagedListView(
              pagingController: controller.stockTransferPaging,
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: REdgeInsets.only(bottom: 80),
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
    final _screenXPadding = AcnooGlobalSpacing.screeXPadding;
    final _screenYPadding = AcnooGlobalSpacing.screeYPadding;
    return Container(
      padding: REdgeInsets.symmetric(
        horizontal: _screenXPadding,
        vertical: _screenYPadding,
      ),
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
                    text: '${LangKeys.invoiceId.tr}: ',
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
                  dotActions: [LangKeys.edit.tr, LangKeys.delete.tr]
                      .map((e) => PopupMenuItem<String>(
                          child: Text(e), value: e.toLowerCase()))
                      .toList(),
                  onSelected: (value) async => switch (value) {
                    'edit' => await Get.toNamed('/stock-transfer', arguments: {
                        "isEditMode": true,
                        "editValue": item,
                      })?.then((_) => controller.update()),
                    'delete' => _showDeletePopup(context, controller, item.id!),
                    _ => null,
                  },
                  onPrint: () async {
                    /*
                    final _path = await controller.handleGeneratingInvoice(
                      item,
                    );
                    if (_path == null) {
                      return showScaffoldToast(
                        context: context,
                        message:
                            LangKeys.unableToGenerateInvoicePleaseTryAgain.tr,
                      );
                    }
                    */
                    await Get.toNamed(
                      '/invoice-print-setting',
                      arguments: {
                        // 'pdfPath': _path,
                        'invoiceData': item,
                      },
                    );
                  },
                  onShare: () async {
                    final _path = await controller.handleGeneratingInvoice(
                      item,
                    );
                    if (_path == null) {
                      return showScaffoldToast(
                        context: context,
                        message:
                            LangKeys.unableToGenerateInvoicePleaseTryAgain.tr,
                      );
                    }

                    await Share.shareXFiles([XFile(_path)],
                        text: LangKeys.invoice.tr);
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
                  text: '${LangKeys.from.tr}\n',
                  children: [
                    TextSpan(
                      text: item.fromWarehouse?.name ?? LangKeys.inHouse.tr,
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
                  text: '${LangKeys.to.tr}\n',
                  children: [
                    TextSpan(
                      text: item.toWarehouse?.name ?? LangKeys.inHouse.tr,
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
                  text: '${LangKeys.totalQty.tr}\n',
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
                  text: '${LangKeys.freeQty.tr}\n',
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
                  text: '${LangKeys.stockValue.tr}\n',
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
          msg: LangKeys.areYouSureYouWantToDeleteThisWarehouse.tr,
          onCancel: () => Navigator.pop(popupContext),
          onYes: () async {
            await controller
                .deleteStockTransfer(transferId, close: close)
                .then((_) => controller.update());
          },
        ),
      );
}
