import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../../widgets/constants.dart';
import '../../../../../core/helpers/extensions.dart';
import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/helper_widgets/acnoo_top_bar_filter.dart';
import '../../../home/modules/home_screen/widgets/overview_container.dart';
import '../../../../widgets/helper_widgets/acnoo_search_field.dart';

import '../controllers/party_statement_report_controller.dart';

class PartyStatementReportView extends StatelessWidget {
  const PartyStatementReportView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PartyStatementReportController>(
      builder: (controller) => LayoutBuilder(
        builder: (context, constraints) {
          // final _size = constraints.biggest;

          return Scaffold(
            appBar: AppBar(
              title: const Text('Party Statement'),
              actions: [
                Padding(
                  padding: REdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  child: Row(
                    children: [
                      InkWell(
                        // onTap: controller.getPdfSaleReportExcel,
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
                        // onTap: controller.getPdfSalesReport,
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
                          child: Image.asset(
                              'assets/images/acnoo_assets/pdf_icon.png'),
                        ),
                      ),

                      /*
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
                  */
                    ],
                  ),
                )
              ],
            ),
            body: AcnooScaffoldContainer(
              topBar: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Date Filter
                  AcnooTopbarFilter(
                    onSelectDate: (fromDate, toDate) {
                      controller.fromDate = fromDate;
                      controller.toDate = toDate;
                      controller.transactionPaging.refresh();
                    },
                  ),

                  // Overview Containers
                  Obx(
                    () => Row(
                      children: [
                        Expanded(
                          child: OverviewContainer(
                            amount: controller.totalPaid.value,
                            title: 'Paid Amount',
                            bgColor: Color(0xffD7FFEE),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: OverviewContainer(
                            amount: controller.totalDue.value,
                            title: 'Due Amount',
                            bgColor: Color(0xffFFD9D9),
                          ),
                        ),
                      ],
                    ).marginOnly(left: 20, right: 20, top: 14),
                  ),

                  // Search Field
                  AcnooSearchInputField(
                    controller: controller.searchController,
                    showFilterSuffix: false,
                    onChanged: (value) =>
                        controller.transactionPaging.refresh(),
                  ).marginSymmetric(
                    horizontal: 20.w,
                    vertical: 16.h,
                  ),

                  Text(
                    'All Transactions',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                        ),
                  ).marginSymmetric(horizontal: 20.w)
                ],
              ),
              child: RefreshIndicator.adaptive(
                onRefresh: () async => await Future.sync(
                  () => controller.transactionPaging.refresh(),
                ),
                child: PagedListView(
                  pagingController: controller.transactionPaging,
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  builderDelegate:
                      PagedChildBuilderDelegate<Map<String, dynamic>>(
                    itemBuilder: (context, item, index) {
                      return _buildStatementTile(context, item);
                    },
                  ),
                ),
              ),
            ),
            bottomNavigationBar: DecoratedBox(
              decoration: BoxDecoration(color: AcnooAppColors.kWhite),
              child: ObxValue(
                (closingBalance) {
                  final _textStyle =
                      Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: (closingBalance.value <= 0)
                                ? AcnooAppColors.k05
                                : AcnooAppColors.k09,
                            fontWeight: FontWeight.w600,
                          );
                  return Container(
                    color: _textStyle?.color?.withOpacity(0.125),
                    padding: REdgeInsets.fromLTRB(20, 16, 20, 14),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Closing Due Balance: ',
                          style: _textStyle,
                        ),
                        Text(
                          "${AcnooUtils.businessCurrency}${closingBalance.value.addCommaSeparator}",
                          style: _textStyle,
                        ),
                      ],
                    ),
                  );
                },
                controller.closingBalance,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildStatementTile(BuildContext context, Map<String, dynamic> item) {
    final bool _isOpeningBalance = item["isOpeningBalance"] ?? false;
    return Container(
      padding: REdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Row(
        children: [
          // Transaction Details Field
          Expanded(
            flex: 4,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item['transactionMode'] ?? 'N/A',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                      ),
                ),
                Text(
                  item['transactionDate'] ?? "N/A",
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontSize: 14.sp,
                        color: AcnooAppColors.kParagraphColor,
                      ),
                )
              ],
            ),
          ),

          // Invoice Field
          Expanded(
            flex: 3,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  _isOpeningBalance
                      ? 'Invocie'
                      : "#${item['transactionInvoice'] ?? 'N/A'}",
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.normal,
                        fontSize: 16.sp,
                        color: AcnooAppColors.kParagraphColor,
                      ),
                ),
                if (!_isOpeningBalance)
                  Text(
                    "Balance",
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.normal,
                          fontSize: 14.sp,
                        ),
                  )
              ],
            ),
          ),

          // Balance Fields
          Expanded(
            flex: 3,
            child: Column(
              // mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: _isOpeningBalance
                  ? [
                      Text(
                        AcnooUtils.businessCurrency +
                            ((item['transactionAmount'] as num?) ?? 0)
                                .addCommaSeparator,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: AcnooAppColors.k09,
                              fontWeight: FontWeight.w600,
                            ),
                      )
                    ]
                  : [
                      Text(
                        AcnooUtils.businessCurrency +
                            ((item['transactionAmount'] as num?) ?? 0)
                                .addCommaSeparator,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontWeight: FontWeight.normal,
                              color: AcnooAppColors.kParagraphColor,
                              fontSize: 14.sp,
                            ),
                      ),
                      Text(
                        AcnooUtils.businessCurrency +
                            ((item['ledgerBalance'] as num?) ?? 0)
                                .addCommaSeparator,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontWeight: FontWeight.w600,
                              fontSize: 16.sp,
                            ),
                      ),
                    ],
            ),
          ),
        ],
      ),
    );
  }
}
