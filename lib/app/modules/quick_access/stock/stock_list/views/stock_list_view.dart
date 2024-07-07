import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../../../services/language/lang_keys.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../../../../widgets/empty_view.dart';
import '../../../../../widgets/helper_widgets/acnoo_filter_bottom_sheet.dart';
import '../../../../../widgets/helper_widgets/acnoo_search_field.dart';
import '../../../../home/modules/home_screen/widgets/overview_container.dart';
import '../../../product/product_list/widgets/product_card.dart';
import '../controllers/stock_list_controller.dart';

class StockListView extends StatelessWidget {
  const StockListView({super.key});

  @override
  Widget build(BuildContext context) {
    final _screenXPadding = AcnooGlobalSpacing.screeXPadding;
    final _screenYPadding = AcnooGlobalSpacing.screeYPadding;
    return GetBuilder<StockListController>(
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Text(Get.arguments?['appbarTitle'] ?? LangKeys.stockList.tr),
          actions: [
            Padding(
              padding: REdgeInsets.symmetric(
                horizontal: _screenXPadding,
                vertical: _screenYPadding,
              ),
              child: Row(
                children: [
                  ReportGenBtn.excelIcon(
                    onTap: controller.getStockReportExcel,
                  ),
                  const RSizedBox(width: 16),
                  ReportGenBtn.pdfIcon(
                    onTap: () async {
                      var _pdfPath = await controller.getPdfStockReport();
                      if (_pdfPath == null) {
                        showScaffoldToast(
                          context: context,
                          message: LangKeys.someThingWentWrongPleaseTryAgain.tr,
                        );
                        return;
                      }

                      await Share.shareXFiles(
                        [XFile(_pdfPath)],
                        text: LangKeys.stockReport.tr,
                      );
                    },
                  ),

                  /*
                  const RSizedBox(width: 16),
                  ReportGenBtn.printerIcon(),
                  */
                ],
              ),
            )
          ],
        ),
        body: AcnooScaffoldContainer(
          topBar: Column(
            children: [
              // Category Filter
              /*  DropdownButtonFormField2(
                style: AcnooDropdownStyle.textStyle,
                iconStyleData: AcnooDropdownStyle.iconStyle,
                buttonStyleData: AcnooDropdownStyle.buttonStyle,
                dropdownStyleData: AcnooDropdownStyle.dropdownStyle,
                menuItemStyleData: AcnooDropdownStyle.menuItemStyle,
                decoration: InputDecoration(labelText: 'Category'),
                items: [
                  DropdownMenuItem(
                    child: Text('All Category'),
                    value: null,
                  ),
                  ...controller.categoryRepo.categories.map(
                    (category) => DropdownMenuItem(
                      child: Text(category.name),
                      value: category.id,
                    ),
                  )
                ],
                onChanged: (value) {
                  controller.filterProducts(categoryID: value);
                  controller.update();
                },
              ),
              SizedBox(height: 10),*/

              // Overview
              Obx(
                () => Row(
                  children: [
                    Expanded(
                      child: OverviewContainer(
                        amount: controller.itemQty.value,
                        title: LangKeys.itemQuantity.tr,
                        bgColor: Color(0xffFFECD7),
                        showCurrency: false,
                      ),
                    ),
                    const RSizedBox(width: 8),
                    Expanded(
                      child: OverviewContainer(
                        amount: controller.stockValue.value,
                        title: LangKeys.stockValue.tr,
                        bgColor: Color(0xffD7FFEE),
                      ),
                    ),
                    const RSizedBox(width: 8),
                    Expanded(
                      child: OverviewContainer(
                        amount: controller.lowStock.value,
                        title: LangKeys.lowStock.tr,
                        bgColor: Color(0xffFFD9D9),
                        showCurrency: false,
                      ),
                    ),
                  ],
                ),
              ),
              const RSizedBox(height: 10),

              // Search Field
              AcnooSearchInputField(
                controller: controller.searchController,
                onFilterTap: () => showModalBottomSheet(
                  context: context,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(30),
                    ),
                  ),
                  builder: (context) => AcnooFilterBottomSheet(
                    filters: [
                      AcnooCustomFilters(
                        title: LangKeys.category.tr,
                        keyName: "category",
                        filterItems: [
                          DropdownMenuItem(child: Text('All'), value: -1),
                          ...controller.categoryRepo.categories.map(
                            (category) => DropdownMenuItem(
                              child: Text(category.name),
                              value: category.id,
                            ),
                          )
                        ],
                      )
                    ],
                    selectedValues: {
                      "category": controller.selectedCategoryFilter.value
                    },
                    onChanged: (value) {
                      controller.selectedCategoryFilter(value?["category"]);
                      controller.filterProducts(
                        categoryID: controller.selectedCategoryFilter.value,
                      );
                    },
                  ),
                ),
                onChanged: (value) => controller.handleSearch(query: value),
              )
            ],
          ).marginSymmetric(
            horizontal: _screenXPadding.w,
            vertical: _screenYPadding.h,
          ),
          child: ObxValue(
            (productList) => productList.isEmpty
                ? AcnooEmptyScreen(yourMsg: LangKeys.noProductFound.tr)
                : ListView.builder(
                    itemCount: productList.length,
                    itemBuilder: (context, index) {
                      final _product = productList[index];

                      num _highestPurchasePrice = 0;
                      num _highestSalePrice = 0;
                      num _lowStockQty = 0;

                      if (_product.productStocks != null &&
                          _product.productStocks!.isNotEmpty) {
                        _product.productStocks?.forEach(
                          (stock) {
                            if (stock.purchasePrice != null &&
                                stock.purchasePrice! > _highestPurchasePrice) {
                              _highestPurchasePrice = stock.purchasePrice!;
                              _lowStockQty = stock.lowQuantity ?? 0;
                            }

                            if (stock.unitPrice != null &&
                                stock.unitPrice! > _highestSalePrice) {
                              _highestSalePrice = stock.unitPrice!;
                              _lowStockQty = stock.lowQuantity ?? 0;
                            }
                          },
                        );
                      }

                      return ProductCard(
                        productName: _product.name ?? '',
                        articleCode: _product.skuCode,
                        freeQty: _product.freeQuantity ?? 0,
                        purchasePrice: _highestPurchasePrice,
                        salesPrice: _highestSalePrice,
                        stockQty: _product.quantity ?? 0,
                        lowStockQty: _lowStockQty,

                        // Action
                        onTap: () async => await Get.toNamed(
                          '/product-details',
                          arguments: {"product": _product},
                        )?.then((value) => controller.update()),
                      ).marginSymmetric(vertical: 6.h);
                    },
                  ),
            controller.productList,
          ),
        ),
      ),
    );
  }
}
