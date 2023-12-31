import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../../../../widgets/helper_widgets/acnoo_filter_bottom_sheet.dart';
import '../../../../../widgets/helper_widgets/acnoo_search_field.dart';
import '../controllers/parties_list_controller.dart';

class PartiesListView extends StatelessWidget {
  const PartiesListView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PartiesListController>(
      init: PartiesListController(),
      builder: (controller) => GestureDetector(
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: Scaffold(
          appBar: AppBar(
            title: Text('Parties List'),
            /* actions: [
                Padding(
                padding: REdgeInsets.symmetric(vertical: 16, horizontal: 24),
                child: DropdownButton2(
                  underline: SizedBox(),
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 12.spMax,
                    color: AcnooAppColors.k02,
                  ),
                  customButton: Container(
                    padding: REdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AcnooAppColors.kLine,
                      ),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Row(
                      children: [
                        Obx(
                          () => Text(
                            controller.selectedFilterFrequency.value,
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 12.spMax,
                              fontWeight: FontWeight.w500,
                              color: AcnooAppColors.kWhite,
                            ),
                          ),
                        ),
                        RSizedBox(width: 6),
                        Icon(
                          UniconsLine.angle_down,
                          size: 16.sp,
                          color: AcnooAppColors.kWhite,
                        ),
                      ],
                    ),
                  ),
                  items: controller.filterFrequency
                      .map(
                        (e) => DropdownMenuItem(
                          child: Text(e),
                          value: e,
                        ),
                      )
                      .toList(),
                  onChanged: (value) =>
                      controller.selectedFilterFrequency.value = value!,
                ),
              )
            ],*/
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
            topBar: Visibility(
              visible: !controller.isLoading.value,
              //SearchField
              child: Padding(
                padding: REdgeInsets.fromLTRB(20, 16, 20, 0),
                child: AcnooSearchInputField(
                  onFilterTap: () => showModalBottomSheet(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(30),
                      ),
                    ),
                    context: context,
                    builder: (context) => AcnooFilterBottomSheet<dynamic>(
                      filters: controller.filters.entries
                          .map((filter) => AcnooCustomFilters<dynamic>(
                                title: filter.key,
                                filterItems: filter.value.entries
                                    .map((e) => DropdownMenuItem<dynamic>(
                                          child: Text(e.key),
                                          value: e.value,
                                        ))
                                    .toList(),
                              ))
                          .toList(),
                      selectedValues: {
                        "Party Type": controller.selectedPartyType,
                        "Status": controller.selectedStatus,
                      },
                      onChanged: (value) {
                        controller.selectedPartyType = value?["Party Type"];
                        controller.selectedStatus = value?["Status"];
                        print(controller.selectedPartyType);
                        print(controller.selectedStatus);
                      },
                    ),
                  ),
                  onChanged: (value) {
                    if (value == "") {
                      controller.getParties();
                    } else {
                      controller.getSearchedParties(value);
                    }
                  },
                ),
              ),
            ),
            child: RefreshIndicator.adaptive(
              triggerMode: RefreshIndicatorTriggerMode.anywhere,
              onRefresh: () {
                controller.partyList.clear();

                return controller.getParties();
              },
              child: SingleChildScrollView(
                controller: controller.scrollController,
                physics: AlwaysScrollableScrollPhysics(),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    ListView.builder(
                        physics: NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: controller.partyList.length,
                        itemBuilder: (context, index) {
                          return CustomerTile(
                            party: controller.partyList[index],
                            onTap: () async => await Get.toNamed(
                              '/party-details',
                              arguments: {'party': controller.partyList[index]},
                            )?.then((value) => controller.update()),
                          );
                        }),
                    controller.isLoading.value
                        ? Center(child: CircularProgressIndicator())
                        : SizedBox()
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
