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

  Future<void> fetchSalesReturnData(int pageKey) async {
    rsm.SalesReturnListModel? _data;
    try {
      _data = await salesRepo.getReturnSaleList(
        nextPage: pageKey.toString(),
        searchQuery: searchController.text,
        fromDate: fromDate,
        toDate: toDate,
        // filter: selectedFilter,
      );

      if (_data != null) {
        final _newItems = _data.data?.pagination?.saleReturnList ?? [];
        final _isLastPage = _data.data?.pagination?.lastPage ==
            _data.data?.pagination?.currentPage;

        if (_isLastPage) {
          returnSalesPaging.appendLastPage(_newItems);
        } else {
          final nextPageKey = pageKey + 1;
          returnSalesPaging.appendPage(_newItems, nextPageKey);
        }

        _calculateOverview(saleReturnListModel: _data);
      }
    } catch (error) {
      returnSalesPaging.error = error;
    }
  }

  void _calculateOverview({
    rsm.SalesReturnListModel? saleReturnListModel,
  }) {
    totalSalesReturn(0);
    totalPurchaseReturn(0);
    if (saleReturnListModel == null) return;
    totalSalesReturn(saleReturnListModel.data?.totalGrandTotal ?? 0);
  }
  //------------Sales Return List Pagination Properties------------//

  @override
  void onInit() {
    tabController = TabController(length: 2, vsync: this);
    returnSalesPaging.addPageRequestListener(
      (pageKey) => fetchSalesReturnData(pageKey),
    );
    super.onInit();
  }
}
