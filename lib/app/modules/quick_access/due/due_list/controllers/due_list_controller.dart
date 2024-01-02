import 'package:electronics_pos/app/data/business/due_list/due_list_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:intl/intl.dart';

import '../../../../../data/business/due_list/due_list_repo.dart';

class DueListController extends GetxController {
  final dueListRepo = DueListRepoSingleton.instance;

  RxBool isLoading = false.obs;
  Future<void> getDueListData() async {
    isLoading(true);
    bool complete = await dueListRepo.getDueList();
    complete ? isLoading(false) : isLoading(true);
  }

  //------------Sales List Filter Properties------------//
  late final TextEditingController searchController = TextEditingController();
  final int pageSize = 4;
  String? fromDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
  String? toDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
  String? selectedFilter;
  //Filter By Frequency
  Map<String, dynamic> filters = <String, dynamic>{
    'All Sales': null,
    'Due Sales': 'Due',
    'Paid Sales': 'Paid',
    'Return Sales': 'Return',
    'Loan Sales': 'Loan',
  };
  //------------Sales List Filter Properties------------//

  //------------Sales List Pagination Properties------------//
  final PagingController<int, DueData> pagingController =
      PagingController(firstPageKey: 1);

  Future<List<DueData>> getSalesList(int pageKey) async {
    DueListModel? _data;
    try {
      final result = await dueListRepo.searchDueList(
        nextPage: pageKey.toString(),
        searchQuery: searchController.text,
        fromDate: fromDate,
        toDate: toDate,
        filter: selectedFilter,
      );

      if (result != null) {
        _data = result['data'] as DueListModel;
        return _data.data?.data ?? [];
      }
    } catch (error) {
      print('Error fetching sales list: $error');
    } finally {}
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

  //-----------Amount Calculation-----------//
  RxNum totalDue = RxNum(0);
  RxNum dueCollected = RxNum(0);
  //-----------Amount Calculation-----------//

  @override
  void onInit() async {
    pagingController.addPageRequestListener(
      (pageKey) => pagination(pageKey: pageKey),
    );
    super.onInit();
  }
}
