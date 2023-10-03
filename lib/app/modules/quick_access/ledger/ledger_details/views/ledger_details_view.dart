import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:electronics_pos/app/modules/quick_access/parties/party_details/widgets/transaction_info.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:intl/intl.dart';
import 'package:unicons/unicons.dart';

import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../controllers/ledger_details_controller.dart';

class LedgerDetailsView extends StatelessWidget {
  const LedgerDetailsView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<LedgerDetailsController>(
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Padding(
            padding: REdgeInsets.symmetric(vertical: 10),
            child: Row(
              children: [
                AcnooInitialsAvatar(
                  size: 40.spMax,
                  fullName: controller.party.name ?? '',
                  backgroundColor: AcnooAppColors.kWhite,
                  textColor: AcnooAppColors.kPrimary,
                ),
                RSizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RSizedBox(
                      width: 170,
                      child: Text(
                        controller.party.name ?? '',
                        overflow: TextOverflow.ellipsis,
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 18.spMax,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    Text(
                      'Ledger',
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontWeight: FontWeight.normal,
                      ),
                    )
                  ],
                )
              ],
            ),
          ),
          actions: [
            //TODO:add navigation later
            Padding(
              padding: REdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  InkWell(
                    child: Container(
                      height: 36.h,
                      width: 36.h,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AcnooAppColors.kWhite.withOpacity(0.15),
                      ),
                      child: Icon(IconlyBold.chat),
                    ),
                  ),
                  RSizedBox(width: 8),
                  InkWell(
                    child: Container(
                      height: 36.h,
                      width: 36.h,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AcnooAppColors.kWhite.withOpacity(0.15),
                      ),
                      child: Icon(Icons.print_outlined),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
        body: AcnooScaffoldContainer(
          topBar: Padding(
            padding: REdgeInsets.fromLTRB(24, 24, 24, 8),
            child: Column(
              children: [
                //Filters
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: controller.fromDateController,
                        readOnly: true,
                        style: AcnooTextStyle.kSubtitleText
                            .copyWith(fontSize: 14.spMax),
                        decoration: InputDecoration(
                          labelText: 'From Date',
                          hintText: 'Select Date',
                          contentPadding: REdgeInsets.symmetric(
                              horizontal: 8, vertical: 14),
                        ),
                        onTap: () => showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime(2023),
                          lastDate: DateTime(2024),
                        ).then(
                          (value) => controller.fromDateController.text =
                              DateFormat('dd MMM yyyy').format(value!),
                        ),
                      ),
                    ),
                    RSizedBox(width: 12),

                    //To Date Selector
                    Expanded(
                      child: TextFormField(
                        controller: controller.toDateController,
                        readOnly: true,
                        style: AcnooTextStyle.kSubtitleText
                            .copyWith(fontSize: 14.spMax),
                        decoration: InputDecoration(
                          labelText: 'To Date',
                          hintText: 'Select Date',
                          contentPadding: REdgeInsets.symmetric(
                              horizontal: 8, vertical: 14),
                        ),
                        onTap: () => showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime(2023),
                          lastDate: DateTime(2024),
                        )..then(
                            (value) => controller.toDateController.text =
                                DateFormat('dd MMM yyyy').format(value!),
                          ),
                      ),
                    ),
                    RSizedBox(width: 12),

                    //Frequency Selector
                    Expanded(
                      child: DropdownButton2(
                        underline: SizedBox(),
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 14.spMax,
                          color: AcnooAppColors.k03,
                        ),
                        dropdownStyleData: DropdownStyleData(width: 100),
                        customButton: InputDecorator(
                          decoration: InputDecoration(
                            label: Text(
                              'Daily',
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 20.sp,
                                color: AcnooAppColors.k02,
                              ),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(controller.selectedFilterByFrequency.value),
                              Icon(
                                UniconsLine.angle_down,
                                color: AcnooAppColors.k03,
                              )
                            ],
                          ),
                        ),
                        items: controller.filterByFrequency
                            .map((e) =>
                                DropdownMenuItem(child: Text(e), value: e))
                            .toList(),
                        onChanged: (value) {
                          controller.selectedFilterByFrequency.value = value!;
                          controller.update();
                        },
                      ),
                    ),
                  ],
                ),
                RSizedBox(height: 24),

                //Transaction Overview
                LargeOverviewCard(
                  value1: '\$500',
                  title1: 'Total Sale',
                  value2: '\$200',
                  title2: 'Total Due',
                )
              ],
            ),
          ),
          child: ListView.builder(
            itemCount: 30,
            itemBuilder: (context, index) => TransactionInfoWidget(
              status: index % 2 != 0 ? 'Paid' : 'Unpaid',
              customerName: controller.party.name,
              dateTime: DateTime.now(),
              totalAmount: 2000,
              paidAmount: 1500,
              dueAmount: 500,
            ),
          ),
        ),
      ),
    );
  }
}
