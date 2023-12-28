import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:electronics_pos/app/widgets/empty_view.dart';
import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:unicons/unicons.dart';

import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../../parties/party_details/widgets/transaction_info.dart';
import '../controllers/due_list_controller.dart';

class DueListView extends StatelessWidget {
  const DueListView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<DueListController>(
      init: DueListController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Text('Due List'),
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
          onPressed: () async => await Get.toNamed('/due-collection')?.then(
            (value) {
              controller.handleGroupingParties();
              controller.handleCalculate(controller.tabIndex);
              controller.update();
            },
          ),
          label: Text('+ Payment'),
        ),

        body: AcnooScaffoldContainer(
          topBarBgColor: AcnooAppColors.kbg,
          topBar: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              //TabBar
              TabBar(
                controller: controller.tabController,
                labelColor: AcnooAppColors.kPrimary,
                unselectedLabelColor: AcnooAppColors.k03,
                isScrollable: true,
                tabs: controller.partyRoles
                    .map(
                      (e) => Tab(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Text(e),
                        ),
                      ),
                    )
                    .toList(),
              ),

              //Overview Container
              Container(
                padding: REdgeInsets.symmetric(horizontal: 20, vertical: 16),
                height: 60.h,
                decoration: BoxDecoration(
                  color: AcnooAppColors.kbg,
                  border: Border(
                    bottom: BorderSide(
                      color: AcnooAppColors.kLine,
                    ),
                  ),
                ),
                child: Stack(
                  children: [
                    Align(
                      alignment: Alignment.center,
                      child: VerticalDivider(
                        thickness: 2.5,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Total Due',
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 16.spMax,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          AcnooUtils.numberFormatter(
                            inputNumber: controller.totalDueAmount,
                          ),
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                            color: AcnooAppColors.k05,
                            fontSize: 16.spMax,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              //Search Field
              Container(
                padding: REdgeInsets.fromLTRB(20, 16, 20, 8),
                color: AcnooAppColors.kWhite,
                child: TextFormField(
                  controller: controller.searchController,
                  decoration: AcnooInputDecoration.kSearchTextField.copyWith(
                    prefixIcon: Icon(FeatherIcons.search, size: 24.sp),
                    hintText: 'Search here...',
                  ),
                  onChanged: (value) => controller.update(),
                ),
              ),
            ],
          ),
          child: controller.isLoading.value
              ? Center(child: CircularProgressIndicator())
              : TabBarView(
                  controller: controller.tabController,
                  children:
                      List.generate(controller.partyRoles.length, (index) {
                    final currentList =
                        controller.groupedDueList[controller.partyRoles[index]];

                    return currentList == null || currentList.isEmpty
                        ? AcnooEmptyScreen(yourMsg: 'No Due Found')
                        : ListView.builder(
                            shrinkWrap: true,
                            itemCount: currentList.length,
                            itemBuilder: (context, index) {
                              final transactionInfo = currentList[index];

                              controller.foundDue(
                                currentList[index]
                                    .party
                                    ?.name
                                    ?.toLowerCase()
                                    .contains(controller.searchController.text
                                        .toLowerCase()),
                              );

                              return Visibility(
                                visible: controller.foundDue.value,
                                child: TransactionInfoWidget(
                                  customerName: transactionInfo.party?.name,
                                  transactionID: transactionInfo.invoice ?? '',
                                  totalAmount: transactionInfo.grandTotal ?? 0,
                                  paidAmount: transactionInfo.totalPaid ?? 0,
                                  dueAmount:
                                      transactionInfo.payableDueAmount ?? 0,
                                  dateTime: DateTime.tryParse(
                                      transactionInfo.saleDate!),
                                  status: "Due",
                                  totalInstallment: 10,
                                  paidInstallment: 5,
                                  customOptions: ["Collect"],
                                  customAction: (value) async =>
                                      await Get.toNamed('/due-collection',
                                          arguments: {
                                        'singleCollect': true,
                                        'dueData': transactionInfo,
                                      })?.then(
                                    (value) {
                                      controller.handleGroupingParties();
                                      controller
                                          .handleCalculate(controller.tabIndex);
                                      controller.update();
                                    },
                                  ),
                                ),
                              );
                            },
                          );
                  }),
                ),
        ),
      ),
    );
  }
}
