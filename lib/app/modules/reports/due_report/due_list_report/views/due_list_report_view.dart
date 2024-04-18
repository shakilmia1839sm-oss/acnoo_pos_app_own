import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import 'package:get/get.dart';

import '../../../../../widgets/constants.dart';
import '../../../../../widgets/empty_view.dart';
import '../../../../../widgets/helper_widgets/acnoo_filter_bottom_sheet.dart';
import '../../../../../../core/helpers/extensions.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/helper_widgets/acnoo_search_field.dart';
import '../../../../home/modules/home_screen/widgets/overview_container.dart';
import '../controllers/due_list_report_controller.dart';

class DueListReportView extends StatelessWidget {
  const DueListReportView({super.key});
  @override
  Widget build(BuildContext context) {
    return GetX<DueListReportController>(
      init: DueListReportController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: const Text('Due Report'),
          actions: [
            Padding(
              padding: REdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                children: [
                  InkWell(
                    onTap: () async {
                      // var data = await GenerateExcelReport()
                      //     .generateSellReport(controller.salesList);
                      // await Share.shareXFiles([XFile(data)],
                      //     text: 'Sale Report');
                    },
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
                        'assets/images/acnoo_assets/sheet_icon.png',
                      ),
                    ),
                  ),
                  RSizedBox.horizontal(16),
                  InkWell(
                    onTap: controller.getPdfDueListReport,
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
                  */
                ],
              ),
            )
          ],
        ),
        body: AcnooScaffoldContainer(
          topBar: Column(
            children: [
              //Overview Containers
              Row(
                children: [
                  Expanded(
                    child: OverviewContainer(
                      amount: controller.salesDue,
                      title: 'Customer Due',
                      bgColor: Color(0xffFFD9D9),
                    ),
                  ),
                  const Gap(10),
                  Expanded(
                    child: OverviewContainer(
                      amount: controller.purchaseDue,
                      title: 'Supplier Due',
                      bgColor: Color(0xffD7FFEE),
                    ),
                  ),
                ],
              ),
              const Gap(16),

              //SearchField
              AcnooSearchInputField(
                onFilterTap: () => showModalBottomSheet(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(30),
                    ),
                  ),
                  context: context,
                  builder: (context) => AcnooFilterBottomSheet<String?>(
                    filters: [
                      AcnooCustomFilters(
                        title: 'Party Type',
                        filterItems: controller.filters.entries
                            .map(
                              (filter) => DropdownMenuItem<String?>(
                                child: Text(filter.key),
                                value: filter.value,
                              ),
                            )
                            .toList(),
                      ),
                    ],
                    selectedValues: {'Party Type': controller.selectedFilter},
                    onChanged: (value) async {
                      controller.selectedFilter = value?['Party Type'];
                      await controller.getDueList();
                    },
                  ),
                ),
                onChanged: (value) async {
                  controller.searchController.text = value;
                  await controller.getDueList();
                },
              ),
            ],
          ).paddingOnly(top: 20, left: 20, right: 20),
          child: controller.isLoading.value
              ? Center(child: CircularProgressIndicator())
              : controller.duePartyList.isEmpty
                  ? AcnooEmptyScreen(yourMsg: 'No data found!')
                  : ListView.builder(
                      itemCount: controller.duePartyList.length,
                      itemBuilder: (context, index) {
                        final _dueParty = controller.duePartyList[index];

                        return __buildDuePartyTile(
                          context,
                          partyName: _dueParty.name,
                          partyType: int.tryParse(_dueParty.partyType ?? '0'),
                          totalDue: _dueParty.partyTotalDue,
                        );
                      },
                    ),
        ),
      ),
    );
  }

  Widget __buildDuePartyTile(
    BuildContext context, {
    String? partyName,
    num? totalDue,
    int? partyType,
  }) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints.biggest;
        return ListTile(
          horizontalTitleGap: 12.fWidth(_size),
          visualDensity: VisualDensity(horizontal: -2, vertical: -2),
          leading: AcnooInitialsAvatar(
            fullName: partyName ?? 'N/A',
          ),
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                partyName ?? '',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AcnooAppColors.k02,
                    ),
              ),
              Text(
                "${AcnooUtils.businessCurrency}${totalDue?.addCommaSeparator ?? '0'}",
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AcnooAppColors.k02,
                    ),
              ),
            ],
          ),
          subtitle: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                switch (partyType) {
                  1 => 'Supplier',
                  2 => 'Dealer',
                  3 => 'Retailer',
                  4 => 'Wholesaler',
                  _ => 'Retailer',
                },
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: switch (partyType) {
                        1 => AcnooAppColors.kPrimary,
                        2 => AcnooAppColors.k07,
                        3 => AcnooAppColors.k09,
                        4 => AcnooAppColors.k06,
                        _ => AcnooAppColors.k09,
                      },
                    ),
              ),
              Text(
                'Total Due',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AcnooAppColors.k05,
                    ),
              ),
            ],
          ),
        );
      },
    );
  }
}
