import 'package:electronics_pos/app/widgets/generate_pdf.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../data/products/purchase/purchase_list_model.dart';
import '../../../../data/products/purchase/purchase_repo.dart';

class PurchaseReportController extends GetxController {
  //-------------Api Repo-------------//
  final purchaseRepo = PurchaseRepoSingleton.instance;
  RxList<PurchaseData> purchaseLists = <PurchaseData>[].obs;
  //-------------Api Repo-------------//

  String? fromDate;
  String? toDate;
  String? selectedPurchaseType;

  Map<String, dynamic> filters = <String, dynamic>{
    'All Purchase': null,
    'Paid Purchase': 'Paid',
    'Due Purchase': 'Due',
    'Return Purchase': 'Return',
  };

  //------------Purchases List Pagination Properties------------//
  final PagingController<int, PurchaseData> pagingController =
      PagingController(firstPageKey: 1);
  bool _isLastPage = false;
  Future<List<PurchaseData>> getPurchasesList(int pageKey) async {
    try {
      final result = await purchaseRepo.searchPurchaseList(
        nextPage: pageKey.toString(),
        searchQuery: searchController.text,
        fromDate: fromDate,
        toDate: toDate,
        filter: selectedPurchaseType,
      );

      if (result != null) {
        var _data = result['data'] as PurchaseListModel;

        _isLastPage =
            _data.data?.purchase?.lastPage == _data.data?.purchase?.currentPage;
        purchaseLists.addAll(_data.data?.purchase?.data ?? []);
        purchaseLists.refresh();
        return _data.data?.purchase?.data ?? [];
      }
    } catch (error) {
      print('Error fetching Purchases list: $error');
    }

    return [];
  }


  getPdfPurchaseReport() async {
    List<List<String>> purchaseReport = [
      ['S.L', 'Date', 'Invoice', 'Name', 'Total', 'Paid', 'Due', 'Status']
    ];
    // List<String> tableHeader = [
    //   'S.L', 'Name', 'Category', 'Sale Price', 'Purchase Price', 'Stock Value', 'Stock', 'Status'
    // ];
    for (int i = 0; i < purchaseLists.length; i++) {
      purchaseReport.add([
        i.toString(),
        purchaseLists[i].purchaseDate!.toString(),
        purchaseLists[i].invoice!,
        purchaseLists[i].party?.name ?? "N/A",
        purchaseLists[i].grandTotal.toString(),
        purchaseLists[i].paidAmount.toString(),
        purchaseLists[i].dueAmount.toString(),
        purchaseLists[i].dueAmount!.toDouble() <= 0 ? "Paid" : "Due",
      ]);
    }
    var data = await generatePurchaseReportPdf(purchaseReport: purchaseReport,fromDate: fromDate ?? DateTime.now().toString().substring(0,10),toDate: toDate ?? DateTime.now().toString().substring(0,10));
    await Share.shareXFiles([XFile(data)], text: 'Purchase Report');
  }


  Future<void> pagination({required int pageKey}) async {
    try {
      final newItems = await getPurchasesList(pageKey);

      if (_isLastPage) {
        pagingController.appendLastPage(newItems);
      } else {
        final nextPageKey = pageKey + 1;
        pagingController.appendPage(newItems, nextPageKey);
      }
    } catch (error) {
      pagingController.error = error;
    }
  }
  //------------Purchases List Pagination Properties------------//

  late final TextEditingController searchController = TextEditingController();

  @override
  void onInit() {
    pagingController.addPageRequestListener(
      (pageKey) => pagination(pageKey: pageKey),
    );
    super.onInit();
  }
}
