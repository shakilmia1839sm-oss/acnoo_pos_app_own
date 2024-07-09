import 'package:flutter/material.dart';

import 'package:feather_icons/feather_icons.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../../../services/language/lang_keys.dart';
import '../../../../../data/business/sales/sale/return_sales_model.dart' as rSm;
import '../../../../../data/products/purchase/purchase_return_list_model.dart'
    as prlm;
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../../../../widgets/helper_widgets/acnoo_date_filter_dropdown.dart';
import '../../../../../widgets/helper_widgets/acnoo_search_field.dart';
import '../../../../home/modules/home_screen/widgets/overview_container.dart';
import '../../../parties/party_details/widgets/transaction_info.dart';
import '../controllers/return_list_controller.dart';

class ReturnListView extends StatelessWidget {
  const ReturnListView({super.key});
  @override
  Widget build(BuildContext context) {
    final _screenXPadding = AcnooGlobalSpacing.screeXPadding;
    final _screenYPadding = AcnooGlobalSpacing.screeYPadding;
    return GetBuilder<ReturnListController>(
      init: ReturnListController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Text(LangKeys.returnList.tr),
          actions: [
            Padding(
              padding: REdgeInsets.symmetric(
                vertical: _screenXPadding,
                horizontal: _screenYPadding,
              ),
              child: AcnooDateFilterDropdown(
                onChanged: ({fromDate, toDate}) {
                  controller.fromDate = fromDate;
                  controller.toDate = toDate;
                  controller.returnSalesPaging.refresh();
                  controller.returnPurchasePaging.refresh();
                },
              ),
            )
          ],
        ),
        body: AcnooScaffoldContainer(
          topBar: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Obx(
                () => Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Total Sale Return Overview
                    Expanded(
                      child: OverviewContainer(
                        amount: controller.totalSalesReturn.value,
                        title: LangKeys.saleReturn.tr,
                        bgColor: const Color(0xffD7FFEE),
                      ),
                    ),
                    const RSizedBox(width: 10),

                    // Total Purchase Return Overview
                    Expanded(
                      child: OverviewContainer(
                        amount: controller.totalPurchaseReturn.value,
                        title: LangKeys.purchaseReturn.tr,
                        bgColor: const Color(0xffFFD9D9),
                      ),
                    ),
                  ],
                ),
              ).marginOnly(left: 20.w, right: 20.w, top: 20.h, bottom: 12.h),

              // Tabbar
              Container(
                width: double.maxFinite,
                decoration: BoxDecoration(color: AcnooAppColors.kbg),
                child: TabBar(
                  controller: controller.tabController,
                  tabs: [LangKeys.saleReturn.tr, LangKeys.purchaseReturn.tr]
                      .map((e) => Tab(text: e))
                      .toList(),
                  labelColor: AcnooAppColors.kPrimary,
                  unselectedLabelColor: AcnooAppColors.kParagraphColor,
                  labelPadding: EdgeInsets.zero,
                ),
              ),
            ],
          ).marginOnly(bottom: _screenYPadding.h),
          child: TabBarView(
            controller: controller.tabController,
            children: [
              __buildSalesReturnList(context, controller),
              __buildPurchaseReturnList(context, controller),
            ],
          ),
        ),
      ),
    );
  }

  Widget __buildSalesReturnList(
    BuildContext context,
    ReturnListController controller,
  ) {
    final _screenXPadding = AcnooGlobalSpacing.screeXPadding;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Sale Return SearchField
        AcnooSearchInputField(
          showFilterSuffix: false,
          controller: controller.saleSearchController,
          onChanged: (value) => controller.returnSalesPaging.refresh(),
        ).marginSymmetric(horizontal: _screenXPadding.w),

        // Sale Return List
        Flexible(
          child: RefreshIndicator.adaptive(
            onRefresh: () async => await Future.sync(
              () => controller.returnSalesPaging.refresh(),
            ),
            child: PagedListView(
              pagingController: controller.returnSalesPaging,
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              builderDelegate: PagedChildBuilderDelegate<rSm.SaleReturnData>(
                itemBuilder: (context, item, index) {
                  return TransactionOverviewCard(
                    customerName: item.party?.name,
                    currentStatus: LangKeys.returns.tr,
                    status: <String, Color>{
                      LangKeys.paid.tr: AcnooAppColors.k09,
                      LangKeys.due.tr: AcnooAppColors.k05,
                      LangKeys.returns.tr: AcnooAppColors.k07,
                    },
                    invoiceNumber: (item.prefix != null && item.invoice != null)
                        ? "${item.prefix}${item.invoice}"
                        : 'N/A',
                    invoiceDate: item.returnDate!,
                    calcValues: <String, num>{
                      LangKeys.total.tr: item.grandTotal ?? 0,
                      LangKeys.paid.tr: item.paidAmount ?? 0,
                      LangKeys.returns.tr: item.paidAmount ?? 0,
                    },
                    calcValuesStyle: <String, TextStyle?>{
                      LangKeys.returns.tr:
                          Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: Colors.red,
                                fontWeight: FontWeight.w500,
                              )
                    },
                    customActionWidget: [
                      DefaultTransactionAction(
                        showDotMenu: false,
                        onPrint: () => Get.toNamed(
                          '/invoice-print-setting',
                          arguments: {'invoiceData': item},
                        ),
                        onShare: () async {
                          final _path = await controller
                              .handleGeneratingSaleReturnInvoice(item);

                          if (_path != null) {
                            final result = await Share.shareXFiles(
                              [XFile(_path)],
                              text: LangKeys.invoice.tr,
                            );

                            if (result.status == ShareResultStatus.success) {
                              print(LangKeys.thankYouForSharingThisInvoice.tr);
                            }
                          } else {
                            return showScaffoldToast(
                              context: context,
                              message:
                                  LangKeys.someThingWentWrongPleaseTryAgain.tr,
                            );
                          }
                        },
                      ),
                      InkResponse(
                        onTap: () async => await Get.toNamed(
                          '/add-sale-return',
                          arguments: {
                            'isEditMode': true,
                            'returnInvoice': item,
                          },
                        ),
                        child: Icon(
                          FeatherIcons.edit3,
                          color: AcnooAppColors.k03,
                        ),
                      )
                    ],
                  );
                },
              ),
            ),
          ),
        )
      ],
    );
  }

  Widget __buildPurchaseReturnList(
    BuildContext context,
    ReturnListController controller,
  ) {
    final _screenXPadding = AcnooGlobalSpacing.screeXPadding;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Purchase Return SearchField
        AcnooSearchInputField(
          showFilterSuffix: false,
          controller: controller.purchaseSearchController,
          onChanged: (value) => controller.returnPurchasePaging.refresh(),
        ).marginSymmetric(horizontal: _screenXPadding.w),

        // Purchase Return List
        Flexible(
          child: RefreshIndicator.adaptive(
            onRefresh: () async => await Future.sync(
              () => controller.returnPurchasePaging.refresh(),
            ),
            child: PagedListView(
              pagingController: controller.returnPurchasePaging,
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              builderDelegate: PagedChildBuilderDelegate<prlm.PurchaseReturn>(
                itemBuilder: (context, item, index) {
                  return TransactionOverviewCard(
                    customerName: item.party?.name,
                    currentStatus: LangKeys.returns.tr,
                    status: <String, Color>{
                      LangKeys.paid.tr: AcnooAppColors.k09,
                      LangKeys.due.tr: AcnooAppColors.k05,
                      LangKeys.returns.tr: AcnooAppColors.k07,
                    },
                    invoiceNumber: (item.prefix != null && item.invoice != null)
                        ? "${item.prefix}${item.invoice}"
                        : 'N/A',
                    invoiceDate: item.returnDate!,
                    calcValues: <String, num>{
                      LangKeys.total.tr: item.grandTotal ?? 0,
                      LangKeys.paid.tr: item.paidAmount ?? 0,
                      LangKeys.returns.tr: item.paidAmount ?? 0,
                    },
                    calcValuesStyle: <String, TextStyle?>{
                      LangKeys.returns.tr:
                          Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: Colors.red,
                                fontWeight: FontWeight.w500,
                              )
                    },
                    customActionWidget: [
                      DefaultTransactionAction(
                        showDotMenu: false,
                        onPrint: () => Get.toNamed(
                          '/invoice-print-setting',
                          arguments: {'invoiceData': item},
                        ),
                        onShare: () async {
                          final _path = await controller
                              .handleGeneratingPurchaseReturnInvoice(item);

                          if (_path != null) {
                            final result = await Share.shareXFiles(
                              [XFile(_path)],
                              text: LangKeys.invoice.tr,
                            );

                            if (result.status == ShareResultStatus.success) {
                              print(LangKeys.thankYouForSharingThisInvoice.tr);
                            }
                          } else {
                            return showScaffoldToast(
                              context: context,
                              message:
                                  LangKeys.someThingWentWrongPleaseTryAgain.tr,
                            );
                          }
                        },
                      ),
                      InkResponse(
                        onTap: () async => await Get.toNamed(
                          '/add-purchase-return',
                          arguments: {
                            'isEditMode': true,
                            'returnInvoice': item,
                          },
                        ),
                        child: Icon(
                          FeatherIcons.edit3,
                          color: AcnooAppColors.k03,
                        ),
                      )
                    ],
                  );
                },
              ),
            ),
          ),
        )
      ],
    );
  }
}
