import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/constants.dart';
import '../../../../widgets/helper_widgets/acnoo_filter_bottom_sheet.dart';
import '../../../../widgets/helper_widgets/acnoo_search_field.dart';
import '../../../../widgets/helper_widgets/acnoo_top_bar_filter.dart';
import '../../../home/modules/home_screen/widgets/overview_container.dart';
import '../controllers/daily_collection_report_controller.dart';

class DailyCollectionReportView extends StatelessWidget {
  const DailyCollectionReportView({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder<DailyCollectionReportController>(
      init: DailyCollectionReportController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: const Text('Daily Collection'),
          actions: [
            Padding(
              padding: REdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                children: [
                  ReportGenBtn.excelIcon(),
                  RSizedBox.horizontal(16),
                  ReportGenBtn.pdfIcon(),
                  RSizedBox.horizontal(16),
                  ReportGenBtn.printerIcon(),
                ],
              ),
            )
          ],
        ),
        body: AcnooScaffoldContainer(
          topBar: Column(
            children: [
              //Filters
              AcnooTopbarFilter(
                onSelectDate: (fromDate, toDate) {
                  // controller.fromDate = fromDate;
                  // controller.toDate = toDate;
                  // controller.pagingController.refresh();
                },
              ),

              Row(
                children: [
                  Expanded(
                    child: OverviewContainer(
                      amount: 0,
                      title: 'Sale Amount',
                      bgColor: Color(0xffD7FFEE),
                    ),
                  ),
                  const Gap(10),
                  Expanded(
                    child: OverviewContainer(
                      amount: 0,
                      title: 'Due Amount',
                      bgColor: Color(0xffFFD9D9),
                    ),
                  ),
                ],
              ).marginOnly(left: 20, right: 20, top: 14),

              //Search Field
              Padding(
                padding: REdgeInsets.fromLTRB(24, 16, 24, 12),
                child: AcnooSearchInputField(
                  onFilterTap: () => showModalBottomSheet(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(30),
                      ),
                    ),
                    context: context,
                    builder: (context) => AcnooFilterBottomSheet(
                      filters: [
                        // Party Type Filter
                        AcnooCustomFilters(
                          keyName: 'sale_type',
                          title: 'Sale Type',
                          filterItems: [],
                          //  controller.filters.entries
                          //     .map((e) => DropdownMenuItem(
                          //           child: Text(e.key),
                          //           value: e.value,
                          //         ))
                          //     .toList(),
                        )
                      ],
                      selectedValues: {
                        // "sale_type": controller.selectedSaleType,
                      },
                      onChanged: (value) {
                        // controller.selectedSaleType = value?['Sale Type'];
                        // controller.pagingController.refresh();
                      },
                    ),
                  ),
                  onChanged: (value) {
                    // controller.searchController.text = value;
                    // controller.pagingController.refresh();
                  },
                ),
              ),
            ],
          ),
          child: ListView.builder(
            itemCount: 20,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemBuilder: (context, index) => DecoratedBox(
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: AcnooAppColors.kLine),
                ),
              ),
              child: ListTile(
                contentPadding: EdgeInsets.zero,
                title: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Wade Warren',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w500,
                          ),
                    ),
                    Text(
                      '${AcnooUtils.businessCurrency}5000.00',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w500,
                          ),
                    ),
                  ],
                ),
                subtitle: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '25 Jan 2024',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    Text(
                      'Collect by: Shaidul Islam',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
