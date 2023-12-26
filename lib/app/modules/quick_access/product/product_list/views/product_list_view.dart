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
              )!
                  .then(
                (value) {
                  controller.getProductCategories();
                  controller.handleTabController();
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
                          tabs: List.generate(
                            controller.productCategory.length,
                            (index) => Tab(
                              child: Text(controller.productCategory[index]!),
                            ),
                          ),
                        ),
                      ),

                //Search Field
                Padding(
                  padding: REdgeInsets.fromLTRB(20, 16, 20, 0),
                  child: TextFormField(
                      controller: controller.searchController,
                      decoration:
                          AcnooInputDecoration.kSearchTextField.copyWith(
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
                : TabBarView(
                    controller: controller.tabController,
                    children: List.generate(
                      controller.productCategory.length,
                      (index) => controller.productsRepo.productList.isEmpty
                          ? AcnooEmptyScreen(yourMsg: 'No Product Found')
                          :
                          // !controller.foundProduct.value
                          //     ? AcnooEmptyScreen(yourMsg: "No Product Found"):
                          ListView.builder(
                              keyboardDismissBehavior:
                                  ScrollViewKeyboardDismissBehavior.onDrag,
                              itemCount:
                                  controller.productsRepo.productList.length,
                              itemBuilder: (context, productIndex) {
                                controller.foundProduct(
                                  controller.searchController.text.isEmpty
                                      ? true
                                      : controller.productsRepo
                                          .productList[productIndex].name!
                                          .toLowerCase()
                                          .contains(
                                            controller.searchController.text
                                                .toLowerCase(),
                                          ),
                                );
                                return Visibility(
                                  visible:
                                      controller.productCategory[index] == "All"
                                          ? true
                                          : controller
                                                  .productsRepo
                                                  .productList[productIndex]
                                                  .productCategory
                                                  ?.name ==
                                              controller.productCategory[index],
                                  child: Visibility(
                                    visible: controller.foundProduct.value,
                                    child: Padding(
                                      padding: REdgeInsets.only(
                                          top: index == 0 ? 16 : 8),
                                      child: ProductCard(
                                        onTap: () async => await Get.toNamed(
                                          '/product-details',
                                          arguments: {
                                            "productID": controller.productsRepo
                                                .productList[productIndex].id
                                          },
                                        )?.then(
                                          (value) => controller.update(),
                                        ),
                                        productName: controller
                                                .productsRepo
                                                .productList[productIndex]
                                                .name ??
                                            '',
                                        articleCode: controller.productsRepo
                                            .productList[productIndex].skuCode,
                                        freeQty: controller
                                                .productsRepo
                                                .productList[productIndex]
                                                .freeQuantity ??
                                            0,
                                        purchasePrice: double.parse(
                                          controller
                                              .productsRepo
                                              .productList[productIndex]
                                              .purchasePrice
                                              .toString(),
                                        ),
                                        salesPrice: double.parse(
                                          controller
                                              .productsRepo
                                              .productList[productIndex]
                                              .salePrice
                                              .toString(),
                                        ),
                                        stockQty: controller
                                                .productsRepo
                                                .productList[productIndex]
                                                .quantity ??
                                            0,
                                      ),
                                    ),
                                  ),
                                );
                              }),
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
