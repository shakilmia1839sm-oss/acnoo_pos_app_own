import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../../data/products/purchase/purchase_list_model.dart';
import '../../../../data/products/purchase/purchase_repo.dart';

class PurchaseReportController extends GetxController {
  //-------------Api Repo-------------//
  final purchaseRepo = PurchaseRepoSingleton.instance;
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
        return _data.data?.purchase?.data ?? [];
      }
    } catch (error) {
      print('Error fetching Purchases list: $error');
    }

    return [];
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
