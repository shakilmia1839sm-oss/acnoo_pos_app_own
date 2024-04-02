import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:electronics_pos/app/modules/quick_access/parties/party_details/widgets/transaction_info.dart';
import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:unicons/unicons.dart';

import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/constants.dart';
import '../controllers/loan_statement_report_controller.dart';

class LoanStatementReportView extends GetView<LoanStatementReportController> {
  const LoanStatementReportView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Loan Statement'),
        actions: [
          Padding(
            padding: REdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Row(
              children: [
                InkWell(
                  child: Container(
                    height: 30.h,
                    width: 30.h,
                    padding: REdgeInsets.all(5),
                    decoration: BoxDecoration(
                      // color: AcnooAppColors.kWhite.withOpacity(0.22),
                      border: Border.all(
                        color: AcnooAppColors.kWhite,
                        width: 1.2,
                        strokeAlign: BorderSide.strokeAlignOutside,
                      ),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Image.asset(
                        'assets/images/acnoo_assets/sheet_icon.png'),
                  ),
                ),
                RSizedBox.horizontal(16),
                InkWell(
                  child: Container(
                    height: 30.h,
                    width: 30.h,
                    padding: REdgeInsets.all(5),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AcnooAppColors.kWhite,
                        width: 1.2,
                        strokeAlign: BorderSide.strokeAlignOutside,
                      ),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child:
                        Image.asset('assets/images/acnoo_assets/pdf_icon.png'),
                  ),
                ),
                RSizedBox.horizontal(16),
                InkWell(
                  child: Container(
                    height: 30.h,
                    width: 30.h,
                    padding: REdgeInsets.all(5),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AcnooAppColors.kWhite,
                        width: 1.2,
                        strokeAlign: BorderSide.strokeAlignOutside,
                      ),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Image.asset(
                        'assets/images/acnoo_assets/printer_icon.png'),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
      body: AcnooScaffoldContainer(
        topBar: Column(
          children: [
            //Filters
            Padding(
              padding: REdgeInsets.fromLTRB(24, 24, 24, 16),
              child: Row(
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
                        contentPadding:
                            REdgeInsets.symmetric(horizontal: 8, vertical: 14),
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
                        contentPadding:
                            REdgeInsets.symmetric(horizontal: 8, vertical: 14),
                      ),
                      onTap: () => showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(2023),
                        lastDate: DateTime(2024),
                      ).then(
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
                              size: 16.spMax,
                              color: AcnooAppColors.k03,
                            )
                          ],
                        ),
                      ),
                      items: controller.filterByFrequency
                          .map(
                              (e) => DropdownMenuItem(child: Text(e), value: e))
                          .toList(),
                      onChanged: (value) {
                        controller.selectedFilterByFrequency.value = value!;
                        controller.update();
                      },
                    ),
                  ),
                ],
              ),
            ),

            //Overview Card
            Container(
              padding: REdgeInsets.symmetric(vertical: 12),
              color: AcnooAppColors.kbg3,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Column(
                    children: [
                      Text(
                        '${AcnooUtils.businessCurrency}400,000.00',
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 16.spMax,
                          fontWeight: FontWeight.w600,
                          color: AcnooAppColors.k09,
                        ),
                      ),
                      RSizedBox.vertical(4),
                      Text(
                        'Total Loan Paid',
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 14.spMax,
                          color: AcnooAppColors.kParagraphColor,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    height: 54.h,
                    width: 2.5,
                    margin: REdgeInsets.symmetric(horizontal: 20),
                    color: AcnooAppColors.kLine,
                  ),
                  Column(
                    children: [
                      Text(
                        '${AcnooUtils.businessCurrency}50,000.00',
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 16.spMax,
                          fontWeight: FontWeight.w600,
                          color: AcnooAppColors.k05,
                        ),
                      ),
                      RSizedBox.vertical(4),
                      Text(
                        'Total Loan Due',
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 14.spMax,
                          color: AcnooAppColors.kParagraphColor,
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),

            //Search Field
            Padding(
              padding: REdgeInsets.fromLTRB(24, 16, 24, 12),
              child: TextFormField(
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
                        MdiIcons.tuneVariant,
                        color: AcnooAppColors.kWhite,
                        size: 24.sp,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        child: ListView.builder(
          itemCount: 15,
          itemBuilder: (context, index) => TransactionInfoWidget(
            status: index % 2 == 0 ? 'Paid' : 'Unpaid',
            customerName: 'John Doe',
            transactionID: '21546',
            totalAmount: 7000,
            totalInstallment: 7,
            paidAmount: 3000,
            paidInstallment: 3,
            salesType: 'Loan',
            dueAmount: 4000,
            dateTime: DateTime.now(),
          ),
        ),
      ),
    );
  }
}
