import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:electronics_pos/app/modules/quick_access/parties/party_details/widgets/transaction_info.dart';
import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:electronics_pos/app/widgets/empty_view.dart';
import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:unicons/unicons.dart';

import '../../../../../widgets/constants.dart';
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
              controller.handleGroupingPurchase();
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
                          tabs: [
                            Tab(text: 'All Purchase'),
                            ...controller.groupedPurchaseList.entries
                                .map((e) => Tab(text: e.key))
                                .toList()
                          ],
                        ),
                      ),

                //Search Field
                Padding(
                  padding: REdgeInsets.fromLTRB(20, 16, 20, 12),
                  child: TextFormField(
                    decoration: AcnooInputDecoration.kSearchTextField.copyWith(
                      prefixIcon: Icon(FeatherIcons.search, size: 24.sp),
                      hintText: 'Search here...',
                    ),
                  ),
                ),
              ],
            ),
            child: controller.isLoading.value
                ? Center(child: CircularProgressIndicator())
                : TabBarView(
                    controller: controller.tabController,
                    children: [
                      // All Purchase
                      (controller.purchaseRepo.purchaseList?.data?.purchase
                                      ?.data ??
                                  [])
                              .isEmpty
                          ? AcnooEmptyScreen(yourMsg: "No Purchase Found")
                          : ListView.builder(
                              keyboardDismissBehavior:
                                  ScrollViewKeyboardDismissBehavior.onDrag,
                              padding: REdgeInsets.only(bottom: 80),
                              itemCount: controller.purchaseRepo.purchaseList
                                      ?.data?.purchase?.data?.length ??
                                  0,
                              itemBuilder: (context, index) {
                                final purchaseTransaction = controller
                                    .purchaseRepo
                                    .purchaseList
                                    ?.data
                                    ?.purchase
                                    ?.data?[index];
                                return TransactionInfoWidget(
                                  totalAmount: purchaseTransaction?.totalAmount
                                          ?.toInt() ??
                                      0,
                                  paidAmount: purchaseTransaction?.paidAmount
                                          ?.toInt() ??
                                      0,
                                  dueAmount:
                                      purchaseTransaction?.dueAmount?.toInt() ??
                                          0,
                                  dateTime: DateTime.parse(
                                      purchaseTransaction?.purchaseDate ?? ""),
                                  transactionID:
                                      purchaseTransaction?.invoice ?? '',
                                  status:
                                      (purchaseTransaction?.dueAmount ?? 0) <= 0
                                          ? "Paid"
                                          : "Unpaid",
                                  customOptions: ["Return", "Edit"],
                                  onReceived: () => print("On Received"),
                                  onReturn: () => print("On Return"),
                                  onEdit: () async => await Get.toNamed(
                                    '/add-purchase',
                                    arguments: {
                                      "isEditMode": true,
                                      "editPurchaseValue": controller
                                          .purchaseRepo
                                          .purchaseList
                                          ?.data
                                          ?.purchase
                                          ?.data?[index],
                                    },
                                  )?.then(
                                    (value) {
                                      controller.handleGroupingPurchase();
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
                                );
                              },
                            ),

                      ...controller.groupedPurchaseList.entries
                          .map((groupedPurchaseList) {
                        return ListView.builder(
                          padding: REdgeInsets.only(bottom: 80),
                          itemCount: groupedPurchaseList.value.length,
                          itemBuilder: (context, index) {
                            final purchaseTransaction =
                                groupedPurchaseList.value[index];
                            return TransactionInfoWidget(
                              totalAmount:
                                  purchaseTransaction.totalAmount?.toInt() ?? 0,
                              paidAmount:
                                  purchaseTransaction.paidAmount?.toInt() ?? 0,
                              dueAmount:
                                  purchaseTransaction.dueAmount?.toInt() ?? 0,
                              dateTime: DateTime.parse(
                                  purchaseTransaction.purchaseDate ?? ""),
                              transactionID: purchaseTransaction.invoice ?? '',
                              status: (purchaseTransaction.dueAmount ?? 0) <= 0
                                  ? "Paid"
                                  : "Unpaid",
                              onReceived: () => print("On Received"),
                              onReturn: () => print("On Return"),
                              onEdit: () async => await Get.toNamed(
                                '/add-purchase',
                                arguments: {
                                  "isEditMode": true,
                                  "editPurchaseValue": purchaseTransaction,
                                },
                              )?.then(
                                (value) {
                                  controller.handleGroupingPurchase();
                                  controller.handleTabController();
                                },
                              ),
                              onDelete: () => Get.dialog(
                                ShowRemoveAlert(
                                  msg:
                                      'Are you sure you want to delete this product?',
                                  onCancel: () => Get.close(1),
                                  onYes: () async {
                                    await controller
                                        .deletePurchase(purchaseTransaction.id!)
                                        .then(
                                          (value) => Get.close(1),
                                        );
                                  },
                                ),
                              ),
                            );
                          },
                        );
                      }).toList(),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
