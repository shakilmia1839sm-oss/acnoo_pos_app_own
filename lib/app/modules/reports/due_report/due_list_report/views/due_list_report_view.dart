import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../../services/language/lang_keys.dart';
import '../../../../../../core/helpers/extensions.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../../../../widgets/empty_view.dart';
import '../../../../../widgets/helper_widgets/acnoo_filter_bottom_sheet.dart';
import '../../../../../widgets/helper_widgets/acnoo_search_field.dart';
import '../../../../home/modules/home_screen/widgets/overview_container.dart';
import '../controllers/due_list_report_controller.dart';

class DueListReportView extends StatelessWidget {
  const DueListReportView({super.key});
  @override
  Widget build(BuildContext context) {
    final _screenXPadding = AcnooGlobalSpacing.screeXPadding;
    final _screenYPadding = AcnooGlobalSpacing.screeYPadding;
    return GetX<DueListReportController>(
      init: DueListReportController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Text(LangKeys.dueReport.tr),
          actions: [
            Padding(
              padding: REdgeInsets.symmetric(
                horizontal: _screenXPadding,
                vertical: _screenYPadding,
              ),
              child: Row(
                children: [
                  ReportGenBtn.excelIcon(
                    onTap: controller.getDueListReportExcel,
                  ),
                  const RSizedBox(width: 16),
                  ReportGenBtn.pdfIcon(
                    onTap: controller.getPdfDueListReport,
                  ),

                  /*
                  const RSizedBox(width: 16),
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
              //Overview Containers
              Row(
                children: [
                  Expanded(
                    child: OverviewContainer(
                      amount: controller.salesDue,
                      title: LangKeys.customerDue.tr,
                      bgColor: Color(0xffFFD9D9),
                    ),
                  ),
                  const RSizedBox(width: 10),
                  Expanded(
                    child: OverviewContainer(
                      amount: controller.purchaseDue,
                      title: LangKeys.supplierDue.tr,
                      bgColor: Color(0xffD7FFEE),
                    ),
                  ),
                ],
              ),
              const RSizedBox(height: 16),

              //SearchField
              AcnooSearchInputField(
                controller: controller.searchController,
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
                        keyName: 'party_type',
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
                    selectedValues: {'party_type': controller.selectedFilter},
                    onChanged: (value) async {
                      controller.selectedFilter = value?['party_type'];
                      await controller.getDueList();
                    },
                  ),
                ),
                onChanged: (_) async => await controller.getDueList(),
              ),
            ],
          ).paddingOnly(
            top: _screenYPadding,
            left: _screenXPadding,
            right: _screenXPadding,
          ),
          child: controller.isLoading.value
              ? const Center(child: CircularProgressIndicator())
              : controller.duePartyList.isEmpty
                  ? AcnooEmptyScreen(yourMsg: LangKeys.noDataFound.tr)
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
    final _screenXPadding = AcnooGlobalSpacing.screeXPadding;

    return ListTile(
      horizontalTitleGap: 12.w,
      contentPadding: REdgeInsets.symmetric(horizontal: _screenXPadding),
      visualDensity: const VisualDensity(horizontal: -2, vertical: -2),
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
            AcnooUtils.getPartyType(partyType?.toString()),
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AcnooUtils.getPartyRoleColor(partyType?.toString()),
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
  }
}
