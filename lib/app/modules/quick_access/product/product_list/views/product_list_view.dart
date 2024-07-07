import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../../services/language/lang_keys.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../../../../widgets/empty_view.dart';
import '../../../../../widgets/helper_widgets/acnoo_filter_bottom_sheet.dart';
import '../../../../../widgets/helper_widgets/acnoo_search_field.dart';
import '../controllers/product_list_controller.dart';
import '../widgets/product_card.dart';

class ProductListView extends StatelessWidget {
  const ProductListView({super.key});
  @override
  Widget build(BuildContext context) {
    final _screenXPadding = AcnooGlobalSpacing.screeXPadding;
    final _screenYPadding = AcnooGlobalSpacing.screeYPadding;
    return GetBuilder<ProductListController>(
      init: ProductListController(),
      builder: (controller) => GestureDetector(
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: Scaffold(
          appBar: AppBar(
            title: Text(LangKeys.productList.tr),
            actions: [
              PopupMenuButton(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4)),
                itemBuilder: (context) => controller.popupMenuOptions.entries
                    .map(
                      (e) => PopupMenuItem(
                        child: Text(e.key),
                        onTap: () => Future.delayed(
                          Duration.zero,
                          () => Get.toNamed(e.value),
                        ),
                      ),
                    )
                    .toList(),
              )
            ],
          ),

          //Action Button
          bottomNavigationBar: Container(
            padding: REdgeInsets.symmetric(
              horizontal: _screenXPadding,
              vertical: _screenYPadding,
            ),
            color: AcnooAppColors.kWhite,
            child: TextButton(
              onPressed: () async => await Get.toNamed(
                '/add-new-product',
                arguments: {"isEditMode": false},
              ),
              style: AcnooButtonStyle.kPrimaryTextButton,
              child: Text(LangKeys.addNewProduct.tr),
            ),
          ),

          body: AcnooScaffoldContainer(
            topBar: AcnooSearchInputField(
              controller: controller.searchController,
              onFilterTap: () => showModalBottomSheet(
                context: context,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(30.r),
                  ),
                ),
                builder: (context) => AcnooFilterBottomSheet(
                  filters: [
                    AcnooCustomFilters(
                      title: LangKeys.category.tr,
                      keyName: 'category',
                      filterItems: [
                        DropdownMenuItem(
                            child: Text(LangKeys.all.tr), value: -1),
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
            ).marginSymmetric(
              horizontal: _screenXPadding.w,
              vertical: _screenYPadding.h,
            ),
            child: controller.isLoading.value
                ? Center(child: CircularProgressIndicator())
                : ObxValue(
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
                                        stock.purchasePrice! >
                                            _highestPurchasePrice) {
                                      _highestPurchasePrice =
                                          stock.purchasePrice!;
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
      ),
    );
  }
}
