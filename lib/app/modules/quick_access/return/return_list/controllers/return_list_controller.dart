import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:intl/intl.dart';

import '../../../../../data/business/sales/sale/sales_repo.dart';
import '../../../../../data/products/purchase/purchase_repo.dart';
import '../../../../../data/business/sales/sale/return_sales_model.dart' as rsm;

class ReturnListController extends GetxController
    with GetTickerProviderStateMixin {
  //-------------------Repository-------------------//
  final salesRepo = SalesRepoSingleton.instance;
  final purchaseRepo = PurchaseRepoSingleton.instance;
  //-------------------Repository-------------------//

  late TabController tabController;

  //------------Sales Return List Filter Properties------------//
  late final searchController = TextEditingController();
  String? fromDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
  String? toDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
  //------------Sales Return List Filter Properties------------//

  //------------Sales Return List Pagination Properties------------//
  RxNum totalSalesReturn = RxNum(0);
  RxNum totalPurchaseReturn = RxNum(0);
  final PagingController<int, rsm.SaleReturnData> returnSalesPaging =
      PagingController(firstPageKey: 1);

  Future<void> fetchSalesData(int pageKey) async {
    rsm.SalesReturnSalesModel? _data;
    try {
      _data = await salesRepo.getReturnSaleList(
        nextPage: pageKey.toString(),
        searchQuery: searchController.text,
        fromDate: fromDate,
        toDate: toDate,
        // filter: selectedFilter,
      );

      if (_data != null) {
        final _newItems = _data.pagination?.data ?? [];
        final _isLastPage =
            _data.pagination?.lastPage == _data.pagination?.currentPage;

        if (_isLastPage) {
          returnSalesPaging.appendLastPage(_newItems);
        } else {
          final nextPageKey = pageKey + 1;
          returnSalesPaging.appendPage(_newItems, nextPageKey);
        }
      } else {
        returnSalesPaging.appendLastPage([]);
      }
    } catch (error) {
      returnSalesPaging.error = error;
    }
  }
  //------------Sales Return List Pagination Properties------------//

  @override
  void onInit() {
    tabController = TabController(length: 2, vsync: this);
    returnSalesPaging.addPageRequestListener(
      (pageKey) => fetchSalesData(pageKey),
    );
    super.onInit();
  }
}
