import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/empty_view.dart';
import '../../../../../widgets/constants.dart';
import '../../../../../widgets/helper_widgets/acnoo_filter_bottom_sheet.dart';
import '../../../../../widgets/helper_widgets/acnoo_search_field.dart';
import '../controllers/parties_list_controller.dart';

class PartiesListView extends StatelessWidget {
  const PartiesListView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetX<PartiesListController>(
      init: PartiesListController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Text('Party List'),
        ),

        //Action Button
        bottomNavigationBar: Container(
          padding: REdgeInsets.symmetric(horizontal: 20, vertical: 16),
          color: AcnooAppColors.kWhite,
          child: TextButton(
            onPressed: () async => await Get.toNamed(
              '/add-parties',
              arguments: {'isEditMode': false},
            )?.then((value) {
              controller.handleSearch(query: controller.searchController.text);
            }),
            style: AcnooButtonStyle.kPrimaryTextButton,
            child: Text('+ Add Parties'),
          ),
        ),

        body: AcnooScaffoldContainer(
          topBar: AcnooSearchInputField(
            onFilterTap: () => showModalBottomSheet(
              context: context,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(30),
                ),
              ),
              builder: (context) => AcnooFilterBottomSheet(
                filters: [
                  AcnooCustomFilters(
                    title: 'Party Type',
                    filterItems: [
                      DropdownMenuItem(child: Text('All'), value: -1),
                      ...[
                        "Supplier",
                        "Dealer",
                        "Retailer",
                        "Wholesaler",
                      ]
                          .asMap()
                          .entries
                          .map(
                            (partyType) => DropdownMenuItem(
                              child: Text(partyType.value),
                              value: partyType.key + 1,
                            ),
                          )
                          .toList()
                    ],
                  )
                ],
                selectedValues: {
                  "Party Type": controller.selectedPartyTypeFilter.value
                },
                onChanged: (value) {
                  controller.selectedPartyTypeFilter(value?["Party Type"]);
                  controller.filterParties(
                    partyTypeID: controller.selectedPartyTypeFilter.value,
                  );
                },
              ),
            ),
            onChanged: (value) {
              controller.searchController.text = value;
              controller.handleSearch(query: value);
            },
          ).marginSymmetric(horizontal: 20, vertical: 16),
          child: controller.isLoading.value
              ? Center(child: CircularProgressIndicator())
              : controller.partyList.isEmpty
                  ? AcnooEmptyScreen(yourMsg: 'No parties found!')
                  : ListView.builder(
                      itemCount: controller.partyList.length,
                      itemBuilder: (context, index) {
                        final _party = controller.partyList[index];

                        if (_party == null) return SizedBox();
                        return CustomerTile(
                          party: _party,
                          onTap: () async => await Get.toNamed(
                            '/party-details',
                            arguments: {'partyId': _party.id},
                          )?.then((value) {
                            controller.handleSearch(
                              query: controller.searchController.text,
                            );
                          }),
                        );
                      },
                    ),
        ),
      ),
    );
  }
}
