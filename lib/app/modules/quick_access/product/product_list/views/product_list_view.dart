import 'package:electronics_pos/app/widgets/empty_view.dart';
import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';

import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../controllers/product_list_controller.dart';
import '../widgets/product_card.dart';

class ProductListView extends StatelessWidget {
  const ProductListView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProductListController>(
      init: ProductListController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Text('Product List'),
          actions: [
            PopupMenuButton(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4)),
                itemBuilder: (context) => controller.popupMenuOptions.entries
                    .map((e) => PopupMenuItem(
                          child: Text(e.key),
                          onTap: () => Future.delayed(
                            Duration.zero,
                            () => Get.toNamed(e.value),
                          ),
                        ))
                    .toList())
          ],
        ),

        //Action Button
        bottomNavigationBar: Container(
          padding: REdgeInsets.symmetric(horizontal: 24, vertical: 16),
          color: AcnooAppColors.kWhite,
          child: TextButton(
            onPressed: () async => await Get.toNamed(
              '/add-new-product',
              arguments: {"isEditMode": false},
            )!
                .then(
              (value) {
                controller.handleGroupingProducts();
                controller.update();
              },
            ),
            style: AcnooButtonStyle.kPrimaryTextButton,
            child: Text('Add New Product'),
          ),
        ),

        body: AcnooScaffoldContainer(
          topBar: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              controller.isLoading.value
                  ? SizedBox()

                  //Product Category Tabs
                  : Container(
                      width: ScreenUtil().screenWidth,
                      decoration: BoxDecoration(color: AcnooAppColors.kbg),
                      child: TabBar(
                        controller: controller.tabController,
                        isScrollable: true,
                        labelColor: AcnooAppColors.kPrimary,
                        unselectedLabelColor: AcnooAppColors.k03,
                        indicatorColor: Color(0xFF577EF1),
                        tabs: [
                          Tab(text: 'All Product'),
                          ...controller.productCategory
                              .map((productCategory) => Tab(
                                    text: productCategory.name,
                                  ))
                              .toList(),
                        ],
                      ),
                    ),

              //Search Field
              Padding(
                padding: REdgeInsets.fromLTRB(24, 16, 24, 0),
                child: TextFormField(
                    controller: controller.searchController,
                    decoration: AcnooInputDecoration.kSearchTextField.copyWith(
                      prefixIcon: Icon(FeatherIcons.search, size: 24.sp),
                      hintText: 'Search here...',
                      suffixIcon: InkResponse(
                        child: Container(
                          margin: REdgeInsets.all(4),
                          height: 44.h,
                          width: 44.h,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AcnooAppColors.kPrimary,
                          ),
                          child: Icon(
                            IconlyBold.scan,
                            color: AcnooAppColors.kWhite,
                            size: 24.sp,
                          ),
                        ),
                      ),
                    ),
                    onChanged: (value) {
                      controller.handleSearch(
                        query: value,
                        productList: controller.currentList,
                      );
                    }),
              ),
            ],
          ),
          child: controller.isLoading.value
              ? Center(child: CircularProgressIndicator())
              : controller.productsRepo.productList.isEmpty
                  ? AcnooEmptyScreen(yourMsg: 'No Product Found')
                  : TabBarView(
                      controller: controller.tabController,
                      children: [
                        controller.searchController.text.isNotEmpty &&
                                controller.searchResults.isEmpty
                            ? AcnooEmptyScreen(yourMsg: 'Product Not Found')
                            : ListView.builder(
                                // itemCount: controller.showableList.length,
                                itemCount: controller.searchResults.isNotEmpty
                                    ? controller.searchResults.length
                                    : controller
                                        .productsRepo.productList.length,
                                // padding: REdgeInsets.fromLTRB(24, 0, 24, 12),
                                itemBuilder: (context, index) {
                                  final product =
                                      controller.searchResults.isNotEmpty
                                          ? controller.searchResults[index]
                                          : controller
                                              .productsRepo.productList[index];
                                  // controller.showableList[index];
                                  return Padding(
                                    padding: REdgeInsets.only(
                                        top: index == 0 ? 16 : 0, bottom: 16),
                                    child: ProductCard(
                                      onTap: () async => await Get.toNamed(
                                        '/product-details',
                                        arguments: {"product": product},
                                      )!
                                          .then(
                                        (value) => controller.update(),
                                      ),
                                      productName: product.name ?? '',
                                      articleCode: product.skuCode,
                                      freeQty: product.freeQuantity ?? 0,
                                      purchasePrice: double.parse(
                                        product.purchasePrice.toString(),
                                      ),
                                      salesPrice: double.parse(
                                        product.salePrice.toString(),
                                      ),
                                      stockQty: product.quantity ?? 0,
                                    ),
                                  );
                                },
                              ),

                        // Category Wise Products
                        ...controller.groupedProducts.entries.map(
                          (groupedList) {
                            return controller
                                        .searchController.text.isNotEmpty &&
                                    controller.searchResults.isEmpty
                                ? AcnooEmptyScreen(yourMsg: 'Product Not Found')
                                : ListView.builder(
                                    // itemCount: controller.showableList.length,
                                    itemCount:
                                        controller.searchResults.isNotEmpty
                                            ? controller.searchResults.length
                                            : groupedList.value.length,
                                    itemBuilder: (context, index) {
                                      final product =
                                          controller.searchResults.isNotEmpty
                                              ? controller.searchResults[index]
                                              : groupedList.value[index];

                                      // controller.showableList[index];
                                      return Padding(
                                        padding: REdgeInsets.only(
                                            top: index == 0 ? 16 : 0,
                                            bottom: 16),
                                        child: ProductCard(
                                          onTap: () async => await Get.toNamed(
                                            '/product-details',
                                            arguments: {"product": product},
                                          )!
                                              .then(
                                            (value) => controller.update(),
                                          ),
                                          productName: product.name ?? '',
                                          articleCode: product.skuCode,
                                          freeQty: product.freeQuantity ?? 0,
                                          purchasePrice: double.parse(
                                              product.purchasePrice.toString()),
                                          salesPrice: double.parse(
                                              product.salePrice.toString()),
                                          stockQty: product.quantity ?? 0,
                                        ),
                                      );
                                    },
                                  );
                          },
                        )
                      ],
                    ),
        ),
      ),
    );
  }
}
