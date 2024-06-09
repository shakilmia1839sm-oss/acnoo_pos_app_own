import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../../../../widgets/empty_view.dart';
import '../../../../../widgets/generate_excel_report.dart';
import '../../../../../widgets/helper_widgets/acnoo_filter_bottom_sheet.dart';
import '../../../../../widgets/helper_widgets/acnoo_search_field.dart';
import '../../../../home/modules/home_screen/widgets/overview_container.dart';
import '../../../product/product_list/widgets/product_card.dart';
import '../controllers/stock_list_controller.dart';

class StockListView extends StatelessWidget {
  const StockListView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<StockListController>(
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Text(Get.arguments?['appbarTitle'] ?? 'Stock List'),
          actions: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                children: [
                  InkWell(
                    onTap: () async {
                      var data = await GenerateExcelReport()
                          .generateStockReport(controller.productList);
                      await Share.shareXFiles([XFile(data)],
                          text: 'Stock Report');
                    },
                    child: Container(
                      height: 30,
                      width: 30,
                      padding: EdgeInsets.all(5),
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
                          'assets/images/acnoo_assets/sheet_icon.png'),
                    ),
                  ),
                  const SizedBox(width: 16),
                  InkWell(
                    onTap: () async {
                      var _pdfPath = await controller.getPdfStockReport();
                      if (_pdfPath == null) {
                        showScaffoldToast(
                          context: context,
                          message: 'Something went wrong, please try again',
                        );
                        return;
                      }

                      await Share.shareXFiles(
                        [XFile(_pdfPath)],
                        text: 'Stock Report',
                      );
                    },
                    child: Container(
                      height: 30,
                      width: 30,
                      padding: EdgeInsets.all(5),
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
                  const SizedBox(width: 16),
                  InkWell(
                    child: Container(
                      height: 30,
                      width: 30,
                      padding: EdgeInsets.all(5),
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
                  ),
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
                        title: "Items Qty",
                        bgColor: Color(0xffFFECD7),
                        showDollaSign: false,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: OverviewContainer(
                        amount: controller.stockValue.value,
                        title: "Stock Value",
                        bgColor: Color(0xffD7FFEE),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: OverviewContainer(
                        amount: controller.lowStock.value,
                        title: "Low Stock",
                        bgColor: Color(0xffFFD9D9),
                        showDollaSign: false,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),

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
                        title: 'Category',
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
                      "Category": controller.selectedCategoryFilter.value
                    },
                    onChanged: (value) {
                      controller.selectedCategoryFilter(value?["Category"]);
                      controller.filterProducts(
                        categoryID: controller.selectedCategoryFilter.value,
                      );
                    },
                  ),
                ),
                onChanged: (value) => controller.handleSearch(query: value),
              )
            ],
          ).marginSymmetric(horizontal: 20, vertical: 16),
          child: ObxValue(
            (productList) => productList.isEmpty
                ? AcnooEmptyScreen(yourMsg: 'No Product Found')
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
                      ).marginSymmetric(vertical: 6);
                    },
                  ),
            controller.productList,
          ),
        ),
      ),
    );
  }
}
