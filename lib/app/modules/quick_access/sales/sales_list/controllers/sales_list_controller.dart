import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:intl/intl.dart';

import '../../../../../data/business/sales/sale/sales_list_model.dart';
import '../../../../../data/business/sales/sale/sales_repo.dart';

class SalesListController extends GetxController {
  final salesRepo = SalesRepoSingleton.instance;

  //------------Sales List Filter Properties------------//
  late final TextEditingController searchController = TextEditingController();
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
  final PagingController<int, SaleData> pagingController =
      PagingController(firstPageKey: 1);

  bool _isLastPage = false;

  Future<List<SaleData>> getSalesList(int pageKey) async {
    SalesListModel? _data;
    try {
      final result = await salesRepo.searchSalesList(
        nextPage: pageKey.toString(),
        searchQuery: searchController.text,
        fromDate: fromDate,
        toDate: toDate,
        filter: selectedFilter,
      );

      if (result != null) {
        _data = result['data'] as SalesListModel;

        _isLastPage =
            _data.data?.sale?.lastPage == _data.data?.sale?.currentPage;
        return _data.data?.sale?.data ?? [];
      }
    } catch (error) {
      print('Error fetching sales list: $error');
    } finally {
      calculateOverview(_data);
    }
    return [];
  }

  Future<void> pagination({required int pageKey}) async {
    try {
      final newItems = await getSalesList(pageKey);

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
  //------------Sales List Pagination Properties------------//

  //Tab Title
  List<String> tabTitle = [
    "All Sales",
    "Due Sales",
    "Paid Sales",
    "Return Sales",
    "Loan Sales",
  ];

  Future<void> deleteSales(int salesID) async {
    await Get.showOverlay(
      asyncFunction: () async {
        try {
          await salesRepo.deleteSales(salesID);
          salesRepo.salesList?.data?.sale?.data!
              .removeWhere((sale) => sale.id == salesID);
        } catch (e) {
          print("Error deleting brand: $e");
        }
      },
      loadingWidget: Center(
        child: CircularProgressIndicator(),
      ),
    ).then(
      (value) => update(),
    );
  }

  RxNum totalSale = RxNum(0);
  RxNum totalDue = RxNum(0);
  RxNum totalReturn = RxNum(0);
  void calculateOverview(SalesListModel? salesListModel) {
    totalSale(0);
    totalDue(0);
    totalReturn(0);
    if (salesListModel == null) return;
    totalSale(salesListModel.data?.saleFilterTotal?.first.saleTotal ?? 0);

    totalDue(salesListModel.data?.saleFilterTotal?.first.saleDue ?? 0);
    totalReturn(salesListModel.data?.saleReturnTotal);
  }

  @override
  void onInit() async {
    pagingController.addPageRequestListener(
      (pageKey) => pagination(pageKey: pageKey),
    );

    super.onInit();
  }
}
