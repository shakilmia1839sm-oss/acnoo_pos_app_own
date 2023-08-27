import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:electronics_pos/app/modules/dashboard/parties/party_details/widgets/transaction_info.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:intl/intl.dart';

import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../controllers/ledger_details_controller.dart';

class LedgerDetailsView extends GetView<LedgerDetailsController> {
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
                  fullName: controller.customer.fullName,
                  backgroundColor: AcnooAppColors.kWhite,
                  textColor: AcnooAppColors.kPrimary,
                ),
                RSizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      controller.customer.fullName,
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 18.spMax,
                        fontWeight: FontWeight.w500,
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
                        readOnly: true,
                        decoration: InputDecoration(
                            labelText: 'From Date', hintText: 'Select Date'),
                        onTap: () => showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime(2023),
                          lastDate: DateTime(2024),
                        ),
                      ),
                    ),
                    RSizedBox(width: 12),

                    //To Date Selector
                    Expanded(
                      child: TextFormField(
                        readOnly: true,
                        decoration: InputDecoration(
                            labelText: 'To Date', hintText: 'Select Date'),
                        onTap: () => showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime(2023),
                          lastDate: DateTime(2024),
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
                          child:
                              Text(controller.selectedFilterByFrequency.value),
                        ),
                        items: [
                          ...controller.filterByFrequency
                              .map((e) =>
                                  DropdownMenuItem(child: Text(e), value: e))
                              .toList(),

                          //Custom Filter
                          DropdownMenuItem(
                            child: Text('Custom'),
                            value: 'Custom',
                            onTap: () => Future.delayed(
                              Duration.zero,
                              () => showDatePicker(
                                context: context,
                                initialDate: DateTime.now(),
                                firstDate: DateTime(2023),
                                lastDate: DateTime(2024),
                              ).then((value) {
                                controller.selectedFilterByFrequency.value =
                                    DateFormat("dd/MM/yy").format(value!);
                                controller.update();
                              }),
                            ),
                          )
                        ],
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
                Container(
                  width: ScreenUtil().screenWidth,
                  padding: REdgeInsets.symmetric(horizontal: 40, vertical: 24),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                      color: AcnooAppColors.kbg,
                      shape: BoxShape.rectangle,
                      borderRadius: BorderRadius.circular(10)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      //Total Sale
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '\$ 500',
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 18.spMax,
                              fontWeight: FontWeight.w500,
                              color: AcnooAppColors.kMenuTitle,
                            ),
                          ),
                          SizedBox(height: 7.h),
                          Text(
                            'Total Sale',
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 16.spMax,
                              color: AcnooAppColors.kParagraphColor,
                            ),
                          )
                        ],
                      ),

                      //Divider
                      Container(
                        height: 50.h,
                        width: 1.w,
                        color: AcnooAppColors.kParagraphColor,
                      ),

                      // Total Due
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '\$ 200',
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 18.spMax,
                              fontWeight: FontWeight.w500,
                              color: AcnooAppColors.k05,
                            ),
                          ),
                          SizedBox(height: 7.h),
                          Text(
                            'Total Sale',
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 16.spMax,
                              color: AcnooAppColors.kParagraphColor,
                            ),
                          )
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          child: ListView.builder(
            itemCount: 30,
            itemBuilder: (context, index) => TransactionInfoWidget(
                status: index % 2 == 0 ? "Paid" : "Unpaid"),
          ),
        ),
      ),
    );
  }
}
