import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../../../services/document_generator/excel_report_generator.dart';
import '../../../../../../services/language/lang_keys.dart';
import '../../../../../data/business/parties/parties_model.dart' as pm;
import '../../../../../data/business/parties/parties_repo.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/generate_pdf.dart';
import '../../../../../widgets/helper_widgets/loading_widget.dart';

class PartiesListController extends GetxController {
  //--------------------Dependencies--------------------//
  final partiesRepo = PartiesRepoSingleton.instance;
  //--------------------Dependencies--------------------//

  //--------------------API Data--------------------//
  RxBool isLoading = RxBool(false);
  Future<List<pm.Party?>> getPartyList() async {
    isLoading(true);
    bool _complete = await partiesRepo.getPartiesList();
    isLoading(!_complete);

    return partiesRepo.partiesList;
  }
  //--------------------API Data--------------------//

  //-------Handle Search & Filter------//
  late final searchController = TextEditingController();
  Rx<int?> selectedPartyTypeFilter = Rx<int?>(-1);
  RxList<pm.Party?> partyList = RxList(<pm.Party?>[]);

  void filterParties({int? partyTypeID}) {
    List<pm.Party?> _filteredList = [];

    if (partyTypeID == null || partyTypeID < 0) {
      _filteredList = partiesRepo.partiesList;
    } else {
      _filteredList = partiesRepo.partiesList
          .where((element) => element?.partyType == partyTypeID.toString())
          .toList();
    }

    partyList.clear();
    partyList.addAll(_filteredList.reversed);
    handleSearch(query: searchController.text);
  }

  void handleSearch({String? query}) {
    partyList.clear();
    bool _filtering = selectedPartyTypeFilter.value != null &&
        selectedPartyTypeFilter.value! > 0;

    if (!_filtering && (query == null || query.isEmpty)) {
      // If no category is selected and no query is provided, add all products
      partyList.addAll(partiesRepo.partiesList);
      return update();
    }

    String _trimmedQuery = query?.trim().toLowerCase() ?? '';

    var _foundList = partiesRepo.partiesList.where((element) {
      var _partyTypeFilter = _filtering
          ? element?.partyType == selectedPartyTypeFilter.value.toString()
          : true;

      var _nameFilter =
          element?.name?.trim().toLowerCase().contains(_trimmedQuery) ?? false;

      var _phoneFilter =
          element?.phone?.trim().toLowerCase().contains(_trimmedQuery) ?? false;

      var _emailFilter =
          element?.email?.trim().toLowerCase().contains(_trimmedQuery) ?? false;

      return _partyTypeFilter && (_nameFilter || _phoneFilter || _emailFilter);
    }).toList();

    partyList.addAll(_foundList);
    update();
  }
  //-------Handle Search & Filter------//

  //-------Delete Party------//
  Future<String?> deleteParty(int? partyID) async {
    return await Get.showOverlay(
      asyncFunction: () async {
        if (partyID == null) return 'Invalid party';

        Map<String, dynamic>? _result = await partiesRepo.deleteParty(partyID);

        if (_result == null) return 'Something went wrong, please try again';

        int _statusCode = _result['statusCode'];
        if (_statusCode != 204) {
          return _result['message']?['message']?['message'].toString();
        }
        return null;
      },
      loadingWidget: const AcnooLoadingWidget(),
    );
  }
  //-------Delete Party------//

  Future<void> handleDueNavigation(pm.Party? party) async {
    await Get.toNamed('/due-collection', arguments: {
      'singleCollect': true,
      'partyId': party?.id,
    })?.then((_) => handleSearch(query: searchController.text));
  }

  @override
  void onInit() async {
    await getPartyList().then((value) => handleSearch());
    super.onInit();
  }

  Future<void> getAllPartiesReportPdf() async {
    final _data = await Get.showOverlay(
      asyncFunction: () async => generateAllPartiesReportPdf(
        partyList: List.from(partyList),
      ),
      loadingWidget: const AcnooLoadingWidget(),
    );

    if (_data == null) {
      return showScaffoldToast(
        context: Get.context!,
        message: LangKeys.unableToGeneratePdfPleaseTryAgain.tr,
      );
    }

    // await Get.toNamed('/invoice-print-setting', arguments: {'pdfPath': _data});
    await Share.shareXFiles([XFile(_data)], text: LangKeys.ledgerListReport.tr);
  }

  Future<void> getAllPartiesReportExcel() async {
    final _data = await Get.showOverlay(
      asyncFunction: () async =>
          await AcnooExcelReportGenerator.generateAllPartiesReport(
        List.from(partyList),
      ),
      loadingWidget: AcnooLoadingWidget(),
    );

    if (_data == null) {
      return showScaffoldToast(
        context: Get.context!,
        message: "Unable to generate report! please try again.",
      );
    }
    await Share.shareXFiles([XFile(_data)], text: 'All Parties Report');
  }
}
