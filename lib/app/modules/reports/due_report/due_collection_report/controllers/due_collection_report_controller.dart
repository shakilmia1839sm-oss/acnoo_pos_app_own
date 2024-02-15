import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../data/business/due_list/due_collection_list_model.dart'
    as dclm;
import '../../../../../data/business/due_list/due_list_repo.dart';

class DueCollectionReportController extends GetxController {
  //------------API Repos------------//
  final dueListRepo = DueListRepoSingleton.instance;
  //------------API Repos------------//

  //------------Sales List Filter Properties------------//
  late final TextEditingController searchController = TextEditingController();
  String? fromDate;
  String? toDate;
  String? selectedFilter;

  //Filter By Frequency
  Map<String, dynamic> filters = <String, dynamic>{
    "All Parties": null,
    "Supplier": "1",
    "Dealer": "2",
    "Retailer": "3",
    "Wholesaler": "4",
  };
  //------------Sales List Filter Properties------------//

  RxBool isLoading = false.obs;
  List<dclm.TransactionInvoice> dueCollectionList = [];
  num salesDue = 0;
  num purchaseDue = 0;
  Future<void> getDueCollectionList() async {
    dclm.DueCollectionReportModel? _data;
    purchaseDue = 0;
    salesDue = 0;
    try {
      isLoading(true);
      dueCollectionList.clear();
      final result = await dueListRepo.searchDueCollectionList(
        // nextPage: pageKey.toString(),
        searchQuery: searchController.text,
        fromDate: fromDate,
        toDate: toDate,
        filter: selectedFilter,
      );

      if (result != null) {
        _data = result['data'] as dclm.DueCollectionReportModel;

        // _isLastPage =
        // _data.data?.dueList?.currentPage == _data.data?.dueList?.lastPage;
        // var _dueList = _makeDueList(_data.data?.dueList ?? []);

        purchaseDue = _data.data?.totalDuePayment ?? 0;
        salesDue = _data.data?.totalDueCollect ?? 0;
        isLoading(false);
        dueCollectionList = _data.data?.data ?? [];

        update();
      }
    } catch (error) {
      print('Error fetching sales list: $error');
    }
    isLoading(false);

    update();
  }

  @override
  void onInit() async {
    await getDueCollectionList();
    super.onInit();
  }
}
