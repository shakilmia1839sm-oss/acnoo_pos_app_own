import 'package:electronics_pos/app/data/business/sales/loss_profit_model.dart';
import 'package:electronics_pos/app/data/customer_demo.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:intl/intl.dart';

import '../../../../../data/business/sales/sale/sales_repo.dart';

class LossProfitController extends GetxController {
  final RxList<AcnooDemoCustomer> customerList =
      AcnooDemoCustomerList.demoCustomers.obs;

  final TextEditingController fromDateController = TextEditingController();
  final TextEditingController toDateController = TextEditingController();
  String? fromDate = DateFormat('dd/MM/yyyy').format(DateTime.now().subtract( const Duration(days: 2) ));
  String? toDate = DateFormat('dd/MM/yyyy').format(DateTime.now());

  List<String> filterByFrequency = [
    "Daily",
    "Weekly",
    "Monthly",
    "Yearly",
  ];
  RxString selectedFilterByFrequency = ''.obs;
  final salesRepo = SalesRepoSingleton.instance;

  var lossProfitModel = LossProfitModel().obs;

  @override
  void onInit() {
    super.onInit();
    fromDateController.text = fromDate!;
    toDateController.text = toDate!;

    selectedFilterByFrequency.value = filterByFrequency.first; pagingController.addPageRequestListener(
          (pageKey) => pagination(pageKey: pageKey),
    );


  }


  final PagingController<int, LossProfit> pagingController =
  PagingController(firstPageKey: 1);

  bool _isLastPage = false;

  Future<List<LossProfit>> getSalesList(int pageKey) async {
    LossProfitModel? _data;
    try {
      final result = await salesRepo.lossProfitList(
        nextPage: pageKey.toString(),
        fromDate: fromDateController.text,
        toDate: toDateController.text,
        filter: selectedFilterByFrequency.value,
      );

      if (result != null) {
        lossProfitModel.value = result;
        update();
        _data = result;

        _isLastPage =
            _data.data?.pagination?.lastPage == _data.data?.pagination?.currentPage;
        return _data.data?.data?.lossProfit ?? [];
      }
    } catch (error) {
      print('Error fetching sales list: $error');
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

}
