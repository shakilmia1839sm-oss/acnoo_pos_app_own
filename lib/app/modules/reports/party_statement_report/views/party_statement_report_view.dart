import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../../../services/language/lang_keys.dart';
import '../../../../../core/helpers/extensions.dart';
import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/constants.dart';
import '../../../../widgets/helper_widgets/acnoo_search_field.dart';
import '../../../../widgets/helper_widgets/acnoo_top_bar_filter.dart';
import '../../../home/modules/home_screen/widgets/overview_container.dart';
import '../controllers/party_statement_report_controller.dart';

class PartyStatementReportView extends StatelessWidget {
  const PartyStatementReportView({super.key});

  @override
  Widget build(BuildContext context) {
    final _screenXPadding = AcnooGlobalSpacing.screeXPadding;
    final _screenYPadding = AcnooGlobalSpacing.screeYPadding;

    return GetBuilder<PartyStatementReportController>(
      builder: (controller) => GestureDetector(
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: Scaffold(
          appBar: AppBar(
            title:  Text(LangKeys.partyStatement.tr),
            actions: [
              Padding(
                padding: REdgeInsets.symmetric(
                  horizontal: _screenXPadding,
                  vertical: _screenYPadding,
                ),
                child: Row(
                  children: [
                    ReportGenBtn.excelIcon(
                      onTap: controller.getPartyStatmentDetailsReportExcel,
                    ),
                    const RSizedBox(width: 16),
                    ReportGenBtn.pdfIcon(
                      onTap: () async {
                        final _path = await controller
                            .getPdfPartyStatementDetailsReport();
                        if (_path == null) {
                          return showScaffoldToast(
                            context: context,
                            message:
                                LangKeys.unableToGeneratePdfPleaseTryAgain.tr,
                          );
                        }
                        // await Share.shareXFiles(
                        //   [XFile(_path)],
                        //   text: 'Ledger Details Report',
                        // );
                        await Get.toNamed(
                          '/invoice-print-setting',
                          arguments: {'pdfPath': _path},
                        );
                      },
                    )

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
                          title: LangKeys.paidAmount.tr,
                          bgColor: Color(0xffD7FFEE),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: OverviewContainer(
                          amount: controller.totalDue.value,
                          title: LangKeys.dueAmount.tr,
                          bgColor: Color(0xffFFD9D9),
                        ),
                      ),
                    ],
                  ).marginOnly(
                    left: _screenXPadding.w,
                    right: _screenXPadding.w,
                    top: _screenYPadding.h,
                  ),
                ),

                // Search Field
                AcnooSearchInputField(
                  controller: controller.searchController,
                  showFilterSuffix: false,
                  onChanged: (value) => controller.transactionPaging.refresh(),
                ).marginSymmetric(
                  horizontal: _screenXPadding.w,
                  vertical: _screenYPadding.h,
                ),

                Text(
                  LangKeys.allTransaction.tr,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                ).marginSymmetric(horizontal: _screenYPadding.w)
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
        ),
      ),
    );
  }

  Widget _buildStatementTile(BuildContext context, Map<String, dynamic> item) {
    final _screenXPadding = AcnooGlobalSpacing.screeXPadding;

    final _hasDue = ((item["dueAmount"] as num?) ?? 0) > 0;
    return Container(
      padding: REdgeInsets.symmetric(horizontal: _screenXPadding, vertical: 8),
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
                  "#${item['transactionInvoice'] ?? 'N/A'}",
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.normal,
                        fontSize: 16.sp,
                        color: AcnooAppColors.kParagraphColor,
                      ),
                ),
                if (_hasDue)
                  Text(
                    LangKeys.due.tr,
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
              children: [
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
                if (_hasDue)
                  Text(
                    AcnooUtils.businessCurrency +
                        ((item['dueAmount'] as num?) ?? 0).addCommaSeparator,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.normal,
                          fontSize: 14.sp,
                          color: AcnooAppColors.k05,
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
