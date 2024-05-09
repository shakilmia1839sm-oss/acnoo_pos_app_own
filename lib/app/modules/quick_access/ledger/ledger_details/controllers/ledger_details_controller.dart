import 'package:electronics_pos/app/data/business/parties/party_ledger_details.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:intl/intl.dart';

import '../../../../../data/business/parties/parties_repo.dart';


class LedgerDetailsController extends GetxController {
  final partiesRepo = PartiesRepoSingleton.instance;
  final PagingController<int, Data?> pagingController =
  PagingController(firstPageKey: 1);
  bool _isLastPage = false;
  String filter = "Yearly";
  late final searchController = TextEditingController();
  var selectedPartyType = Get.arguments['partyId'];
  String? fromDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
  String? toDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
  var totalSales = 0.0;
  var totalDue = 0.0;
  Future<List<Data>> getLedgerList(int pageKey) async {
    PartyLedgerDetails? _data;
    try {
      final result = await partiesRepo.getPartyLedgerDetails(
        nextPage: pageKey,
        search: searchController.text,
        perPage: 10,
        partyId: selectedPartyType,
        from: DateFormat('dd/MM/yyyy').format(getFromAndToDate(filter)),
        to: toDate,
      );

      if (result != null) {
        _data = result;
        totalSales = _data.data?.salePurchaseTotal?.toDouble() ?? 0.0;
        totalDue = _data.data?.currentDue?.toDouble() ?? 0.0;
        _isLastPage = _data.data?.transaction?.lastPage == _data.data?.transaction?.currentPage;
        update();
        return _data.data?.transaction?.data ?? [];
      }
    } catch (error) {
      pagingController.error = error;
      print('Error fetching ledger list: $error');
    }
    return [];
  }

  Future<void> pagination({required int pageKey}) async {
    try {
      final newItems = await getLedgerList(pageKey);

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

  @override
  void onInit() {
    pagingController.addPageRequestListener(
          (pageKey) => pagination(pageKey: pageKey),
    );
    super.onInit();
  }

  DateTime getFromAndToDate(String filter) {
    switch (filter) {
      case "Daily":
        return DateTime.now();
      case "Weekly":
        return DateTime.now().subtract(Duration(days: 7));
      case "Monthly":
        return DateTime.now().subtract(Duration(days: 30));
      case "Yearly":
        return DateTime.now().subtract(Duration(days: 365));
      default:
        return DateTime.now();
    }
  }


}
