import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../../../../../widgets/helper_widgets/acnoo_search_field.dart';
import '../controllers/warehouse_details_controller.dart';
import '../../../../../../../widgets/constants.dart';
import '../../../../../../../widgets/common_widgets.dart';
import '../../../../../../home/modules/home_screen/widgets/overview_container.dart';

import '../../../../../../../data/products/warehouse/warehouse_product_model.dart'
    as wpm;

import '../../../../../../../data/products/warehouse/warehouse_sales_model.dart'
    as wSm;
import '../../../../../../../data/products/warehouse/warehouse_purchase_model.dart'
    as wPrm;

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
              appBar: AppBar(title: Text(Get.parameters['name'] ?? 'N/A')),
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
                          0 => 'Stock Value',
                          1 => 'Total Sales',
                          2 => 'Total Purchase',
                          _ => 'Stock Value',
                        },
                        bgColor: const Color(0xffD7FFEE),
                      ).marginSymmetric(horizontal: 20.w, vertical: 16.h),
                    ),

                    //Search Field
                    Padding(
                      padding: EdgeInsets.fromLTRB(24, 0, 24, 12),
                      child: AcnooSearchInputField(
                          showFilterSuffix: false,
                          onChanged: (value) {
                            controller.searchFieldController.text = value;
                            switch (controller.tabController.index) {
                              case 0:
                                {
                                  controller.productPagingController.refresh();
                                  break;
                                }
                              case 1:
                                {
                                  controller.salePagingController.refresh();
                                  break;
                                }
                              case 2:
                                {
                                  controller.purchasePagingController.refresh();
                                  break;
                                }
                              default:
                                null;
                            }
                            ;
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
    return RefreshIndicator.adaptive(
      onRefresh: () =>
          Future.sync(() => controller.productPagingController.refresh()),
      child: PagedListView(
        pagingController: controller.productPagingController,
        padding: EdgeInsets.only(bottom: 80),
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        builderDelegate: PagedChildBuilderDelegate<wpm.Datum>(
          itemBuilder: (context, item, index) => Text(item.product?.name ?? ''),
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
          itemBuilder: (context, item, index) => Text(item.sale?.invoice ?? ''),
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
          itemBuilder: (context, item, index) =>
              Text(item.purchase?.invoice ?? ''),
        ),
      ),
    );
  }
}
