import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:electronics_pos/app/widgets/empty_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../widgets/common_widgets.dart';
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
            )?.then((value) => controller.update()),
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
                          )?.then((value) => controller.update()),
                        );
                      },
                    ),
        ),
      ),
    );
  }
}

class FilterBottomSheet extends StatelessWidget {
  const FilterBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> status = [
      "Due",
      "Paid",
      "Advanced",
    ];
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: REdgeInsets.symmetric(horizontal: 20, vertical: 12),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(color: AcnooAppColors.kLine, width: 1.2),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Filter',
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontSize: 14.spMax,
                  fontWeight: FontWeight.w500,
                ),
              ),
              InkWell(
                onTap: () => Get.close(1),
                child: Icon(Icons.close, size: 24.sp),
              )
            ],
          ),
        ),
        Padding(
          padding: REdgeInsets.all(20),
          child: GetBuilder<PartiesListController>(
            init: PartiesListController(),
            builder: (controller) {
              return Column(
                children: [
                  DropdownButtonFormField2(
                    decoration: InputDecoration(
                      labelText: 'Party Type*',
                      hintText: 'Select one',
                    ),
                    dropdownStyleData: DropdownStyleData(width: 366.w),
                    items: [],
                    // controller.roleList
                    //     .map(
                    //       (element) => DropdownMenuItem(
                    //         child: Text(element),
                    //         value: element,
                    //       ),
                    //     )
                    //     .toList(),
                    onChanged: (value) {},
                  ),
                  RSizedBox(height: 24),
                  DropdownButtonFormField2(
                    dropdownStyleData: DropdownStyleData(width: 366.w),
                    decoration: InputDecoration(
                      labelText: 'Status*',
                      hintText: 'Select one',
                    ),
                    items: status
                        .map(
                          (element) => DropdownMenuItem(
                            child: Text(element),
                            value: element,
                          ),
                        )
                        .toList(),
                    onChanged: (value) {},
                  ),
                ],
              );
            },
          ),
        ),
        Padding(
          padding: REdgeInsets.fromLTRB(20, 0, 20, 20),
          child: Row(
            children: [
              Expanded(
                child: TextButton(
                  onPressed: () => Get.close(1),
                  style: AcnooButtonStyle.kSecondaryButton.copyWith(
                    foregroundColor:
                        MaterialStateProperty.all(AcnooAppColors.k06),
                    backgroundColor: MaterialStateProperty.all(
                      AcnooAppColors.k06.withOpacity(0.1),
                    ),
                    shape: MaterialStateProperty.all(
                      RoundedRectangleBorder(
                        side: BorderSide(
                          color: AcnooAppColors.k06,
                          width: 1.25,
                        ),
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                  ),
                  child: Text('Cancel'),
                ),
              ),
              RSizedBox(width: 18),
              Expanded(
                child: TextButton(
                  onPressed: () {},
                  style: AcnooButtonStyle.kPrimaryTextButton,
                  child: Text('Apply'),
                ),
              )
            ],
          ),
        )
      ],
    );
  }
}
