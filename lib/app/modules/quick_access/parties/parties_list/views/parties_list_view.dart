import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import "../../../../../../services/language/lang_keys.dart";
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../../../../widgets/empty_view.dart';
import '../../../../../widgets/helper_widgets/acnoo_filter_bottom_sheet.dart';
import '../../../../../widgets/helper_widgets/acnoo_search_field.dart';
import '../controllers/parties_list_controller.dart';

class PartiesListView extends StatelessWidget {
  const PartiesListView({super.key});

  @override
  Widget build(BuildContext context) {
    final _screenXPadding = AcnooGlobalSpacing.screeXPadding;
    final _screenYPadding = AcnooGlobalSpacing.screeYPadding;
    return GetX<PartiesListController>(
      init: PartiesListController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Text(LangKeys.partyList.tr),
          actions: [
            Padding(
              padding: REdgeInsets.symmetric(
                horizontal: _screenXPadding,
                vertical: _screenYPadding,
              ),
              child: Row(
                children: [
                  ReportGenBtn.excelIcon(
                    onTap: controller.getAllPartiesReportExcel,
                  ),
                  RSizedBox.horizontal(16),
                  ReportGenBtn.pdfIcon(
                    onTap: controller.getAllPartiesReportPdf,
                  ),
                  /*
                  RSizedBox.horizontal(16),
                  ReportGenBtn.printerIcon()
                  */
                ],
              ),
            )
          ],
        ),

        //Action Button
        bottomNavigationBar: Container(
          padding: REdgeInsets.symmetric(
            horizontal: _screenXPadding,
            vertical: _screenYPadding,
          ),
          color: AcnooAppColors.kWhite,
          child: TextButton(
            onPressed: () async => await Get.toNamed(
              '/add-parties',
              arguments: {'isEditMode': false},
            )?.then((value) {
              controller.handleSearch(query: controller.searchController.text);
            }),
            style: AcnooButtonStyle.kPrimaryTextButton,
            child: Text('+ ${LangKeys.addParties.tr}'),
          ),
        ),

        body: AcnooScaffoldContainer(
          topBar: AcnooSearchInputField(
            controller: controller.searchController,
            onFilterTap: () => showModalBottomSheet(
              context: context,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(30.r),
                ),
              ),
              builder: (context) => AcnooFilterBottomSheet(
                filters: [
                  AcnooCustomFilters(
                    title: LangKeys.partyTypes,
                    filterItems: [
                      DropdownMenuItem(child: Text(LangKeys.all.tr), value: -1),
                      ...[
                        LangKeys.supplier.tr,
                        LangKeys.dealer.tr,
                        LangKeys.retailer.tr,
                        LangKeys.wholeSeller.tr,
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
                  LangKeys.partyTypes.tr:
                      controller.selectedPartyTypeFilter.value
                },
                onChanged: (value) {
                  controller
                      .selectedPartyTypeFilter(value?[LangKeys.partyTypes.tr]);
                  controller.filterParties(
                    partyTypeID: controller.selectedPartyTypeFilter.value,
                  );
                },
              ),
            ),
            onChanged: (value) => controller.handleSearch(query: value),
          ).marginSymmetric(
            horizontal: _screenXPadding.w,
            vertical: _screenYPadding.h,
          ),
          child: controller.isLoading.value
              ? Center(child: CircularProgressIndicator())
              : controller.partyList.isEmpty
                  ? AcnooEmptyScreen(yourMsg: LangKeys.noPartiesFound.tr)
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
                          dotAction: PopupMenuButton<String>(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4.r),
                            ),
                            child: Icon(MdiIcons.dotsVertical),
                            itemBuilder: (context) => [
                              if ((_party.balance ?? 0) < 0)
                                _party.partyType == "1"
                                    ? LangKeys.payment.tr
                                    : LangKeys.collect.tr,
                              LangKeys.edit.tr,
                              LangKeys.delete.tr
                            ].map((action) {
                              return PopupMenuItem<String>(
                                child: Text(action),
                                value: action.toLowerCase(),
                              );
                            }).toList(),
                            onSelected: (value) async => switch (value) {
                              "payment" ||
                              "collect" =>
                                await controller.handleDueNavigation(
                                  _party,
                                ),
                              "edit" =>
                                await Get.toNamed('/add-parties', arguments: {
                                  "isEditMode": true,
                                  "editPartyValue": _party,
                                })?.then((_) {
                                  controller.handleSearch(
                                    query: controller.searchController.text,
                                  );
                                }),
                              "delete" => await _getDeleteDialog(
                                  context,
                                  controller,
                                  _party.id,
                                ),
                              _ => null,
                            },
                          ),
                        );
                      },
                    ),
        ),
      ),
    );
  }

  Future<void> _getDeleteDialog(
    BuildContext context,
    PartiesListController controller,
    int? partyId,
  ) async =>
      await showDialog(
        context: context,
        builder: (popupContext) => ShowRemoveAlert(
          msg: LangKeys.areYouSureYouWantToDeleteThisParty.tr,
          onCancel: () => Navigator.pop(popupContext),
          onYes: () async {
            String? _status = await controller.deleteParty(partyId);

            if (_status != null) {
              Navigator.pop(popupContext);
              return showScaffoldToast(
                context: context,
                message: _status,
              );
            }
            controller.handleSearch(
              query: controller.searchController.text,
            );
            Get.back(closeOverlays: true);
          },
        ),
      );
}
