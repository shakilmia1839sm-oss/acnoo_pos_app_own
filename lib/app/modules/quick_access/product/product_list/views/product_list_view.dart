import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../../../widgets/common_widgets.dart';
import '../../../../../data/products/products/products_model.dart';
import '../../../../../widgets/helper_widgets/acnoo_filter_bottom_sheet.dart';
import '../../../../../widgets/helper_widgets/acnoo_search_field.dart';
import '../../../../../widgets/constants.dart';
import '../controllers/product_list_controller.dart';
import '../widgets/product_card.dart';

class ProductListView extends StatelessWidget {
  const ProductListView({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProductListController>(
      init: ProductListController(),
      builder: (controller) => GestureDetector(
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: Scaffold(
          appBar: AppBar(
            title: Text('Product List'),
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
            padding: REdgeInsets.symmetric(horizontal: 20, vertical: 16),
            color: AcnooAppColors.kWhite,
            child: TextButton(
              onPressed: () async => await Get.toNamed(
                '/add-new-product',
                arguments: {"isEditMode": false},
              )?.then(
                (value) => value == null
                    ? null
                    : controller.pagingController.refresh(),
              ),
              style: AcnooButtonStyle.kPrimaryTextButton,
              child: Text('Add New Product'),
            ),
          ),

          body: AcnooScaffoldContainer(
            topBar: AcnooSearchInputField(
              onFilterTap: () => showModalBottomSheet(
                context: context,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(30),
                  ),
                ),
                builder: (context) => AcnooFilterBottomSheet(
                  filters: [],
                  onChanged: (value) {},
                ),
              ),
              onChanged: (value) {
                controller.searchController.text = value;
                controller.pagingController.refresh();
              },
            ).marginSymmetric(horizontal: 20, vertical: 16),
            child: RefreshIndicator.adaptive(
              onRefresh: () =>
                  Future.sync(() => controller.pagingController.refresh()),
              child: PagedListView(
                pagingController: controller.pagingController,
                // padding: EdgeInsets.only(bottom: 80),
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                builderDelegate: PagedChildBuilderDelegate<Product>(
                  itemBuilder: (context, product, index) => ProductCard(
                    productName: product.name ?? '',
                    articleCode: product.skuCode,
                    freeQty: product.freeQuantity ?? 0,
                    purchasePrice: product.purchasePrice ?? 0,
                    salesPrice: product.salePrice ?? 0,
                    stockQty: product.quantity ?? 0,
                    lowStockQty: product.lowQuantity,

                    // Action
                    onTap: () async => await Get.toNamed(
                      '/product-details',
                      arguments: {"productID": product.id},
                    )?.then((value) => controller.update()),
                  ).marginSymmetric(vertical: 6),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
