import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:intl/intl.dart';

import '../../../../../data/products/purchase/purchase_list_model.dart';
import '../../../../../data/products/purchase/purchase_repo.dart';

class PurchaseListController extends GetxController
    with GetTickerProviderStateMixin {
  final purchaseRepo = PurchaseRepoSingleton.instance;

  //------------Purchase List Filter Properties------------//
  late final TextEditingController searchController = TextEditingController();
  String? fromDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
  String? toDate = DateFormat('dd/MM/yyyy').format(DateTime.now());

  String? selectedPurchaseType;

  Map<String, dynamic> filters = <String, dynamic>{
    'All Purchase': null,
    'Paid Purchase': 'Paid',
    'Due Purchase': 'Due',
    'Return Purchase': 'Return',
  };
  //------------Purchase List Filter Properties------------//

  //------------Purchase List Pagination Properties------------//
  final PagingController<int, PurchaseData> pagingController =
      PagingController(firstPageKey: 1);
  bool _isLastPage = false;

  Future<List<PurchaseData>> getPurchaseList(int pageKey) async {
    PurchaseListModel? _data;
    try {
      final result = await purchaseRepo.searchPurchaseList(
        nextPage: pageKey.toString(),
        searchQuery: searchController.text,
        fromDate: fromDate,
        toDate: toDate,
        filter: selectedPurchaseType,
      );

      if (result != null) {
        _data = result['data'] as PurchaseListModel;
        _isLastPage =
            _data.data?.purchase?.currentPage == _data.data?.purchase?.lastPage;

        return _data.data?.purchase?.data ?? [];
      }
    } catch (error) {
      print('Error fetching purchase list: $error');
    } finally {
      calculateOverview(_data);
    }

    return [];
  }

  Future<void> pagination({required int pageKey}) async {
    try {
      final newItems = await getPurchaseList(pageKey);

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
  //------------Purchase List Pagination Properties------------//

  RxNum totalPurchase = RxNum(0);
  RxNum totalDue = RxNum(0);
  void calculateOverview(PurchaseListModel? purchaseListModel) {
    totalPurchase(0);
    totalDue(0);
    if (purchaseListModel == null) return;
    totalPurchase(
        purchaseListModel.data?.purchaseFilterTotal?.first.purchaseTotal ?? 0);

    totalDue(
        purchaseListModel.data?.purchaseFilterTotal?.first.purchaseDue ?? 0);
  }

  @override
  void onInit() async {
    pagingController.addPageRequestListener(
      (pageKey) => pagination(pageKey: pageKey),
    );

    super.onInit();
  }
}
