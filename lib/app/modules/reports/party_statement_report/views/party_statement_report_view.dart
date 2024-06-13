import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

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
    return GetBuilder<PartyStatementReportController>(
      builder: (controller) => LayoutBuilder(
        builder: (context, constraints) {
          // final _size = constraints.biggest;

          return GestureDetector(
            onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
            child: Scaffold(
              appBar: AppBar(
                title: const Text('Party Statement'),
                actions: [
                  Padding(
                    padding:
                        REdgeInsets.symmetric(horizontal: 20, vertical: 16),
                    child: Row(
                      children: [
                        InkWell(
                          onTap: controller.getPartyStatmentDetailsReportExcel,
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
                          onTap: () async {
                            final _path = await controller
                                .getPdfPartyStatementDetailsReport();
                            if (_path == null) {
                              return showScaffoldToast(
                                context: context,
                                message:
                                    'Unable to generate pdf! please try again.',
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
            ),
          );
        },
      ),
    );
  }

  Widget _buildStatementTile(BuildContext context, Map<String, dynamic> item) {
    final _hasDue = ((item["dueAmount"] as num?) ?? 0) > 0;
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
                  "#${item['transactionInvoice'] ?? 'N/A'}",
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.normal,
                        fontSize: 16.sp,
                        color: AcnooAppColors.kParagraphColor,
                      ),
                ),
                if (_hasDue)
                  Text(
                    "Due",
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
