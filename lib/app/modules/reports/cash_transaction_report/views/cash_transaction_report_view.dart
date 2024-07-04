import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../services/language/lang_keys.dart';
import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/constants.dart';
import '../../../../widgets/helper_widgets/acnoo_search_field.dart';
import '../../../../widgets/helper_widgets/acnoo_top_bar_filter.dart';
import '../../../home/modules/home_screen/widgets/overview_container.dart';
import '../controllers/cash_transaction_report_controller.dart';

class CashTransactionReportView extends StatelessWidget {
  const CashTransactionReportView({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder<CashTransactionReportController>(
      init: CashTransactionReportController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Text(LangKeys.cashTransaction.tr),
          actions: [
            Padding(
              padding: REdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                children: [
                  ReportGenBtn.excelIcon(),
                  const RSizedBox(width: 16),
                  ReportGenBtn.pdfIcon(),

                  /*
                  RSizedBox.horizontal(16),
                  ReportGenBtn.printerIcon()
                  */
                ],
              ),
            )
          ],
        ),
        body: AcnooScaffoldContainer(
          topBar: Column(
            children: [
              // Date Range Filter
              AcnooTopbarFilter(
                onSelectDate: (fromDate, toDate) {
                  // TODO: Add Filter Action while implementing api
                },
              ),

              // Overview
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: OverviewContainer(
                          amount: 999999999,
                          title: 'Closing Cash',
                          bgColor: const Color(0xffB9FEEC),
                        ),
                      ),
                      const RSizedBox(width: 10),
                      Expanded(
                        child: OverviewContainer(
                          amount: 1000,
                          title: 'Opening Cash',
                          bgColor: const Color(0xffFFF1D7),
                        ),
                      )
                    ],
                  ),
                  const RSizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: OverviewContainer(
                          amount: 999999999,
                          title: 'Deposit',
                          bgColor: const Color(0xffD6F1E0),
                        ),
                      ),
                      const RSizedBox(width: 10),
                      Expanded(
                        child: OverviewContainer(
                          amount: 1000,
                          title: 'Withdraw',
                          bgColor: const Color(0xffFFD9D9),
                        ),
                      )
                    ],
                  ),
                  const RSizedBox(height: 16),

                  // Search Field
                  AcnooSearchInputField()
                ],
              ).marginAll(16.h),
            ],
          ),
          child: Column(
            children: [
              Container(
                padding: REdgeInsets.symmetric(horizontal: 16, vertical: 8),
                color: AcnooAppColors.kbg,
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        "Name & Date",
                        textAlign: TextAlign.start,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        "Txn Type",
                        textAlign: TextAlign.center,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        "Amount",
                        textAlign: TextAlign.end,
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
