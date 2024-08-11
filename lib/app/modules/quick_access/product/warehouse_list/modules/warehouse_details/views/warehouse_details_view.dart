import 'package:electronics_pos/services/language/lang_keys.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:intl/intl.dart';

import '../../../../../../../../core/helpers/extensions.dart';
import '../../../../../../../data/products/warehouse/warehouse_product_model.dart'
    as wpm;
import '../../../../../../../data/products/warehouse/warehouse_purchase_model.dart'
    as wPrm;
import '../../../../../../../data/products/warehouse/warehouse_sales_model.dart'
    as wSm;
import '../../../../../../../widgets/common_widgets.dart';
import '../../../../../../../widgets/constants.dart';
import '../../../../../../../widgets/helper_widgets/acnoo_search_field.dart';
import '../../../../../../home/modules/home_screen/widgets/overview_container.dart';
import '../controllers/warehouse_details_controller.dart';

class WarehouseDetailsView extends StatelessWidget {
  const WarehouseDetailsView({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder<WarehouseDetailsController>(
      init: WarehouseDetailsController(),
      builder: (controller) => LayoutBuilder(
        builder: (context, constraints) {
          // final _size = constraints.biggest;

          return GestureDetector(
            onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
            child: Scaffold(
              appBar: AppBar(title: Text(controller.warehouseName)),
              body: AcnooScaffoldContainer(
                topBar: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Tabbar
                    Container(
                      width: double.maxFinite,
                      decoration: BoxDecoration(color: AcnooAppColors.kbg),
                      child: TabBar(
                        controller: controller.tabController,
                        tabs: [
                          ...controller.tabs.map((label) => Tab(text: label))
                        ],
                        labelColor: AcnooAppColors.kPrimary,
                        unselectedLabelColor: AcnooAppColors.kParagraphColor,
                        labelPadding: EdgeInsets.zero,
                      ),
                    ),

                    // Overview Container
                    Obx(
                      () => OverviewContainer(
                        amount: switch (controller.tabController.index) {
                          0 => controller.totalStockValue.value,
                          1 => controller.totalSaleAmount.value,
                          2 => controller.totalPurchase.value,
                          _ => 0,
                        },
                        title: switch (controller.tabController.index) {
                          0 => LangKeys.stockValue.tr,
                          1 => LangKeys.totalSales.tr,
                          2 => LangKeys.totalPurchase.tr,
                          _ => LangKeys.stockValue.tr,
                        },
                        bgColor: const Color(0xffD7FFEE),
                      ).marginSymmetric(horizontal: 20.w, vertical: 16.h),
                    ),

                    //Search Field
                    Padding(
                      padding: EdgeInsets.fromLTRB(24, 0, 24, 12),
                      child: AcnooSearchInputField(
                          controller: controller.searchFieldController,
                          showFilterSuffix: false,
                          onChanged: (value) =>
                              switch (controller.tabController.index) {
                                0 =>
                                  controller.productPagingController.refresh(),
                                1 => controller.salePagingController.refresh(),
                                2 =>
                                  controller.purchasePagingController.refresh(),
                                _ => null,
                              }),
                    ),
                  ],
                ),
                child: TabBarView(
                  controller: controller.tabController,
                  children: [
                    _buildProductList(context, controller),
                    _buildSalesList(context, controller),
                    _buildPurchaseList(context, controller),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildProductList(
    BuildContext context,
    WarehouseDetailsController controller,
  ) {
    final _titleStyle = Theme.of(context).textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w500,
        );
    final _subtitleStyle = Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: AcnooAppColors.kParagraphColor,
        );
    return RefreshIndicator.adaptive(
      onRefresh: () =>
          Future.sync(() => controller.productPagingController.refresh()),
      child: PagedListView(
        pagingController: controller.productPagingController,
        padding: EdgeInsets.only(bottom: 80),
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        builderDelegate: PagedChildBuilderDelegate<wpm.Datum>(
          itemBuilder: (context, item, index) => InkWell(
            onTap: () async {
              FocusManager.instance.primaryFocus?.unfocus();
              await Get.toNamed(
                '/product-details',
                arguments: {"id": item.productId},
              )?.then(
                (_) => _ == null
                    ? null
                    : controller.productPagingController.refresh(),
              );
            },
            child: Container(
              padding: const EdgeInsets.only(bottom: 10),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: AcnooAppColors.kLine,
                  ),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ListTile(
                    visualDensity: const VisualDensity(
                      horizontal: -4,
                      vertical: -4,
                    ),
                    title: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Text(
                            item.product?.name ?? 'N/A',
                            style: _titleStyle,
                          ),
                        ),
                        Flexible(
                          child: Text(
                            LangKeys.free.tr,
                            style: _titleStyle?.copyWith(fontSize: 14),
                          ),
                        )
                      ],
                    ),
                    subtitle: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Text(
                            item.product?.productCategory?.name ?? 'N/A',
                            style: _subtitleStyle,
                          ),
                        ),
                        Flexible(
                          child: Text(
                            (item.freeQuantity ?? 0).addCommaSeparator,
                            style: _subtitleStyle,
                          ),
                        )
                      ],
                    ),
                  ),
                  ListTile(
                    visualDensity: const VisualDensity(
                      horizontal: -4,
                      vertical: -4,
                    ),
                    title: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Text(LangKeys.purchasePrice.tr, style: _subtitleStyle),
                        ),
                        Flexible(
                          child: Text(LangKeys.stockQty.tr, style: _subtitleStyle),
                        ),
                      ],
                    ),
                    subtitle: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Text(
                            "${AcnooUtils.businessCurrency}${(item.purchasePrice ?? 0).addCommaSeparator}",
                            style: _titleStyle?.copyWith(fontSize: 14),
                          ),
                        ),
                        Flexible(
                          child: Text(
                            (item.quantity ?? 0).addCommaSeparator,
                            style: _titleStyle?.copyWith(
                              fontSize: 14,
                              color: AcnooAppColors.k09,
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSalesList(
    BuildContext context,
    WarehouseDetailsController controller,
  ) {
    return RefreshIndicator.adaptive(
      onRefresh: () =>
          Future.sync(() => controller.salePagingController.refresh()),
      child: PagedListView(
        pagingController: controller.salePagingController,
        padding: EdgeInsets.only(bottom: 80),
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        builderDelegate: PagedChildBuilderDelegate<wSm.Datum>(
          itemBuilder: (context, item, index) => __buildInvoiceTile(
            context,
            partyName: item.sale?.party?.name,
            invoiceNumber:
                ((item.sale?.prefix ?? '') + (item.sale?.invoice ?? '')),
            invoiceDate: item.sale!.saleDate!,
            totalAmount: item.sale?.grandTotal ?? 0,
            paidAmount: item.sale?.paidAmount ?? 0,
            dueAmount: item.sale?.payableDueAmount ?? 0,
            salesBy: item.sale?.user?.name,
            paymentType: item.sale?.paymentType?.name ?? '',
          ),
        ),
      ),
    );
  }

  Widget _buildPurchaseList(
    BuildContext context,
    WarehouseDetailsController controller,
  ) {
    return RefreshIndicator.adaptive(
      onRefresh: () =>
          Future.sync(() => controller.purchasePagingController.refresh()),
      child: PagedListView(
        pagingController: controller.purchasePagingController,
        padding: EdgeInsets.only(bottom: 80),
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        builderDelegate: PagedChildBuilderDelegate<wPrm.Datum>(
          itemBuilder: (context, item, index) => __buildInvoiceTile(
            context,
            partyName: item.purchase?.party?.name,
            invoiceNumber: ((item.purchase?.prefix ?? '') +
                (item.purchase?.invoice ?? '')),
            invoiceDate: item.purchase!.purchaseDate!,
            totalAmount: item.purchase?.grandTotal ?? 0,
            paidAmount: item.purchase?.paidAmount ?? 0,
            dueAmount: item.purchase?.dueAmount ?? 0,
            salesBy: item.purchase?.user?.name,
            paymentType: item.purchase?.paymentType?.name ?? '',
          ),
        ),
      ),
    );
  }

  Widget __buildInvoiceTile(
    BuildContext context, {
    String? partyName,
    String? invoiceNumber,
    required DateTime invoiceDate,
    num totalAmount = 0,
    required String paymentType,
    num paidAmount = 0,
    String? salesBy,
    num dueAmount = 0,
  }) {
    final _titleStyle = Theme.of(context).textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w500,
        );
    final _subtitleStyle = Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: AcnooAppColors.kParagraphColor,
          fontSize: 13,
        );
    final _rData = {
      "": partyName,
      LangKeys.date.tr: DateFormat('dd MMM yyyy').format(invoiceDate),
      LangKeys.salesBy.tr: salesBy,
    };
    final _lData = {
      "": "#${invoiceNumber ?? "N/A"}",
      LangKeys.amount.tr:
          "${AcnooUtils.businessCurrency}${totalAmount.addCommaSeparator}",
      LangKeys.paid.tr: "${AcnooUtils.businessCurrency}${paidAmount.addCommaSeparator}",
      LangKeys.due.tr: "${AcnooUtils.businessCurrency}${dueAmount.addCommaSeparator}",
    };
    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AcnooAppColors.kLine),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ..._rData.entries.map(
                (e) => Text.rich(
                  TextSpan(children: [
                    if (e.key.isEmpty)
                      TextSpan(text: e.value, style: _titleStyle)
                    else
                      TextSpan(
                        text: '${e.key} : ${e.value ?? 'N/A'}',
                        style: _subtitleStyle,
                      )
                  ]),
                ).marginOnly(bottom: 4),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              ..._lData.entries.map(
                (e) => Text.rich(
                  TextSpan(children: [
                    if (e.key.isEmpty)
                      TextSpan(text: e.value, style: _titleStyle)
                    else
                      TextSpan(
                        text: '${e.key} : ${e.value}',
                        style: _subtitleStyle,
                      )
                  ]),
                ).marginOnly(bottom: 4),
              ),
            ],
          )
        ],
      ),
    );
  }
}
