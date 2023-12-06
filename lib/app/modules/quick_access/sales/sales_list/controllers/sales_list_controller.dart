import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:intl/intl.dart';

import '../../../../../data/business/sales/sale/sales_list_model.dart';
import '../../../../../data/business/sales/sale/sales_repo.dart';
import '../../../../../widgets/helper_widgets/acnoo_filter_bottom_sheet.dart';

class SalesListController extends GetxController
    with GetTickerProviderStateMixin {
  late TabController tabController;

  final salesRepo = SalesRepoSingleton.instance;

  //------------Sales List Filter Properties------------//
  late final TextEditingController searchController = TextEditingController();
  final int pageSize = 4;
  String? fromDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
  String? toDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
  String? selectedFilter;
  //Filter By Frequency
  List<AcnooCustomFilters> filters = [
    AcnooCustomFilters(
      title: 'Sales Type*',
      filters: {
        'All Sales': null,
        'Due Sales': 'Due',
        'Paid Sales': 'Paid',
        'Return Sales': 'Return',
        'Loan Sales': 'Loan',
      },
    ),
  ];
  //------------Sales List Filter Properties------------//

  //------------Sales List Pagination Properties------------//
  final PagingController<int, SaleData> pagingController =
      PagingController(firstPageKey: 1);

  Future<List<SaleData>> getSalesList(int pageKey) async {
    try {
      final result = await salesRepo.searchSalesList(
        nextPage: pageKey.toString(),
        searchQuery: searchController.text,
        fromDate: fromDate,
        toDate: toDate,
        filter: selectedFilter,
      );

      if (result != null) {
        var _data = result['data'] as SalesListModel;

        calculateOverview(_data);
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

  RxBool foundSale = RxBool(false);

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
    // totalReturn(salesListModel.data?.saleFilterTotal.first.)
  }

  @override
  void onInit() async {
    super.onInit();

    pagingController.addPageRequestListener(
      (pageKey) => pagination(pageKey: pageKey),
    );
  }
}
