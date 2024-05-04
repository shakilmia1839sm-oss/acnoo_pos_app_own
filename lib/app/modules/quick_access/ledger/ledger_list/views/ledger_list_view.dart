import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../../../widgets/constants.dart';
import '../../../../../widgets/helper_widgets/acnoo_filter_bottom_sheet.dart';
import '../controllers/ledger_list_controller.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/helper_widgets/acnoo_search_field.dart';
import '../../../../../../core/helpers/extensions.dart';
import '../../../../../data/business/parties/party_ledger_list_model.dart'
    as pllm;

class LedgerListView extends StatelessWidget {
  const LedgerListView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LedgerListController>(
      init: LedgerListController(),
      builder: (controller) => LayoutBuilder(
        builder: (context, constraints) {
          final _size = constraints.biggest;

          return GestureDetector(
            onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
            child: Scaffold(
              appBar: AppBar(title: const Text('Ledger')),
              body: AcnooScaffoldContainer(
                topBar: AcnooSearchInputField(
                  controller: controller.searchController,
                  onFilterTap: () => showModalBottomSheet(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(30),
                      ),
                    ),
                    context: context,
                    builder: (context) => AcnooFilterBottomSheet<int?>(
                      filters: [
                        AcnooCustomFilters(
                          title: 'Party Type*',
                          filterItems: {
                            null: 'All',
                            1: 'Supplier',
                            2: 'Dealer',
                            3: 'Retailer',
                            4: 'Wholesaler',
                          }
                              .entries
                              .map(
                                (e) => DropdownMenuItem<int?>(
                                  child: Text(e.value),
                                  value: e.key,
                                ),
                              )
                              .toList(),
                        ),
                      ],
                      selectedValues: {
                        'Party Type*': controller.selectedPartyType,
                      },
                      onChanged: (value) {
                        controller.selectedPartyType = value?['Party Type*'];
                        controller.pagingController.refresh();
                      },
                    ),
                  ),
                  onChanged: (value) => controller.pagingController.refresh(),
                ).marginAll(20.fHeight(_size)),
                child: RefreshIndicator.adaptive(
                  onRefresh: () =>
                      Future.sync(() => controller.pagingController.refresh()),
                  child: PagedListView(
                    pagingController: controller.pagingController,
                    padding: EdgeInsets.only(bottom: 80),
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    builderDelegate: PagedChildBuilderDelegate<pllm.Datum?>(
                      itemBuilder: (context, item, index) {
                        final num _closingBalance =
                            ((item?.balance ?? 0) - (item?.partyTotalDue ?? 0));

                        return __buildDuePartyTile(
                          context,
                          partyName: item?.name ?? 'N/A',
                          partyType: int.tryParse(item?.partyType ?? '0'),
                          closingBalance: _closingBalance,
                          onTap: () async => await Get.toNamed(
                            '/ledger-details',arguments: {
                              'partyId': item?.id,
                              'partyName': item?.name,
                            },
                          ),
                        );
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

  Widget __buildDuePartyTile(
    BuildContext context, {
    String? partyName,
    int? partyType,
    required num closingBalance,
    void Function()? onTap,
  }) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints.biggest;
        return ListTile(
          onTap: onTap,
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
                "${AcnooUtils.businessCurrency}${closingBalance.abs().addCommaSeparator}",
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
                closingBalance <= 0 ? 'Due' : 'Advance',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: closingBalance <= 0
                          ? AcnooAppColors.k05
                          : AcnooAppColors.k09,
                    ),
              ),
            ],
          ),
        );
      },
    );
  }
}
