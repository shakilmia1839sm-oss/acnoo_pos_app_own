import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:unicons/unicons.dart';

import '../../../../../data/products/purchase/purchase_list_model.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../../../../widgets/empty_view.dart';
import '../../../../../widgets/helper_widgets/acnoo_search_field.dart';
import '../../../parties/party_details/widgets/transaction_info.dart';
import '../controllers/purchase_list_controller.dart';

class PurchaseListView extends StatelessWidget {
  const PurchaseListView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<PurchaseListController>(
      init: PurchaseListController(),
      builder: (controller) => GestureDetector(
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: Scaffold(
          appBar: AppBar(
            title: Text('Purchase List'),
            actions: [
              Padding(
                padding: REdgeInsets.symmetric(vertical: 16, horizontal: 20),
                child: DropdownButton2(
                  underline: SizedBox(),
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 12.spMax,
                    color: AcnooAppColors.k02,
                  ),
                  customButton: Container(
                    padding: REdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AcnooAppColors.kLine,
                      ),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Row(
                      children: [
                        Obx(
                          () => Text(
                            controller.selectedFilterFrequency.value,
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 12.spMax,
                              fontWeight: FontWeight.w500,
                              color: AcnooAppColors.kWhite,
                            ),
                          ),
                        ),
                        RSizedBox(width: 6),
                        Icon(
                          UniconsLine.angle_down,
                          size: 16.sp,
                          color: AcnooAppColors.kWhite,
                        ),
                      ],
                    ),
                  ),
                  dropdownStyleData: DropdownStyleData(width: 110.w),
                  items: controller.filterFrequency
                      .map(
                        (e) => DropdownMenuItem(
                          child: Text(e),
                          value: e,
                        ),
                      )
                      .toList(),
                  onChanged: (value) =>
                      controller.selectedFilterFrequency.value = value!,
                ),
              )
            ],
          ),

          //Action Button
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () async =>
                await Get.toNamed('/add-purchase', arguments: {
              "isEditMode": false,
            })!
                    .then((value) {
              controller.update();
            }),
            label: Text('+ Add Purchas'),
          ),
          body: AcnooScaffoldContainer(
              topBar: Column(
                children: [
                  controller.isLoading.value
                      ? SizedBox()

                      //Tabs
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
                              controller.tabTitle.length,
                              (index) => Tab(
                                child: Text(
                                  controller.tabTitle[index],
                                ),
                              ),
                            ),
                          ),
                        ),

                  //Search Field
                  Padding(
                    padding: REdgeInsets.fromLTRB(20, 16, 20, 12),
                    child: AcnooSearchInputField(onChanged: (value) {
                      controller.searchController.text = value;
                      controller.pagingController.refresh();
                    }),

                    /*  TextFormField(
                      controller: controller.searchController,
                      decoration:
                          AcnooInputDecoration.kSearchTextField.copyWith(
                        prefixIcon: Icon(FeatherIcons.search, size: 24.sp),
                        hintText: 'Search here...',
                      ),
                      onChanged: (value) {
                        controller.pagingController.refresh();
                      },
                    ), */
                  ),
                ],
              ),
              child: Obx(
                () => controller.isLoading.value
                    ? Center(child: CircularProgressIndicator())
                    : TabBarView(
                        controller: controller.tabController,
                        children: List.generate(
                          controller.tabTitle.length,
                          (tabIndex) {
                            final purchaseList =
                                controller.purchaseRepo.purchaseLists;

                            return

                                // purchaseList.isEmpty
                                //     ? AcnooEmptyScreen(
                                //         yourMsg: 'No Sales Data Found')
                                //     :

                                Container(
                              child: PagedListView(
                                pagingController: controller.pagingController,
                                keyboardDismissBehavior:
                                    ScrollViewKeyboardDismissBehavior.onDrag,
                                builderDelegate:
                                    PagedChildBuilderDelegate<PurchaseData>(
                                  itemBuilder: (context, item, index) =>
                                      TransactionInfoWidget(
                                    onTap: () => print(item.id),
                                    customerName: item.party?.name,
                                    totalAmount: item.totalAmount?.toInt() ?? 0,
                                    paidAmount: item.paidAmount?.toInt() ?? 0,
                                    dueAmount: item.dueAmount?.toInt() ?? 0,
                                    dateTime:
                                        DateTime.parse(item.purchaseDate ?? ""),
                                    transactionID: item.invoice ?? '',
                                    status: (item.dueAmount ?? 0) <= 0
                                        ? "Paid"
                                        : "Unpaid",
                                    customOptions: ["Return", "Edit"],
                                    onReceived: () => print("On Received"),
                                    onReturn: () => print("On Return"),
                                    onEdit: () async => await Get.toNamed(
                                      '/add-purchase',
                                      arguments: {
                                        "isEditMode": true,
                                        "editPurchaseValue": item,
                                      },
                                    )?.then(
                                      (value) {
                                        controller.handleTabController();
                                      },
                                    ),
                                    /* onDelete: () => Get.dialog(
                                    ShowRemoveAlert(
                                      msg:
                                          'Are you sure you want to delete this product?',
                                      onCancel: () => Get.close(1),
                                      onYes: () async {
                                        await controller
                                            .deletePurchase(
                                                purchaseTransaction!.id!)
                                            .then(
                                              (value) => Get.close(1),
                                            );
                                      },
                                    ),
                                  ), */
                                  ),
                                  noMoreItemsIndicatorBuilder: (context) =>
                                      Padding(
                                    padding: const EdgeInsets.fromLTRB(
                                        20, 20, 20, 40 * 2),
                                    child: Center(
                                      child: Text('No More Data Found'),
                                    ),
                                  ),
                                  noItemsFoundIndicatorBuilder: (context) =>
                                      CircleAvatar(),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
              )),
        ),
      ),
    );
  }
}
