import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../../data/business/sales/sale/sales_list_model.dart';
import '../../../../data/business/sales/sale/sales_repo.dart';

class SalesReportController extends GetxController {
  final salesRepo = SalesRepoSingleton.instance;

  RxList<SaleData> salesList = <SaleData>[].obs;

  String? fromDate;
  String? toDate;

  String? selectedSaleType;

  Map<String, dynamic> filters = <String, dynamic>{
    'All Sale': null,
    'Paid Sale': 'Paid',
    'Due Sale': 'Due',
    'Loan Sale': 'Loan',
    'Return Sale': 'Return',
  };

  //------------Sales List Pagination Properties------------//
  final int pageSize = 4;

  final PagingController<int, SaleData> pagingController =
      PagingController(firstPageKey: 1);

  Future<List<SaleData>> getSalesList(int pageKey) async {
    try {
      final result = await salesRepo.searchSalesList(
        nextPage: pageKey.toString(),
        searchQuery: searchController.text,
        fromDate: fromDate,
        toDate: toDate,
        filter: selectedSaleType,
      );

      if (result != null) {
        var _data = result['data'] as SalesListModel;

        return _data.data?.sale?.data ?? [];
      }
    } catch (error) {
      print('Error fetching sales list: $error');
    }

    return [];
  }

  Future<void> pagination({required int pageKey}) async {
    try {
      final newItems = await getSalesList(pageKey);

      final isLastPage = newItems.length < pageSize;

      if (isLastPage) {
        pagingController.appendLastPage(newItems);
      } else {
        final nextPageKey = pageKey + 1;
        pagingController.appendPage(newItems, nextPageKey);
      }
    } catch (error) {
      pagingController.error = error;
    }
  }
  //------------Sales List Pagination Properties------------//

  late final TextEditingController searchController = TextEditingController();

  // Future<void> handleFilter({
  //   String? fromDate,
  //   String? toDate,
  //   String? searchString,
  //   String? status,
  // }) async {
  //   salesList.clear();
  //   Map<String, dynamic>? result = await salesRepo.searchSalesList(
  //     fromDate: fromDate,
  //     toDate: toDate,
  //     searchQuery: searchString,
  //     filter: status,
  //   );
  //   if (result != null) {
  //     if (result['data'] is SalesListModel) {
  //       final SalesListModel _data = result['data'];
  //       salesList(_data.data?.sale?.data ?? []);
  //     }
  //   }
  //   update();
  // }

  final TextEditingController fromDateController = TextEditingController();
  final TextEditingController toDateController = TextEditingController();

  @override
  void onInit() async {
    pagingController.addPageRequestListener(
      (pageKey) => pagination(pageKey: pageKey),
    );
    super.onInit();
  }
}
