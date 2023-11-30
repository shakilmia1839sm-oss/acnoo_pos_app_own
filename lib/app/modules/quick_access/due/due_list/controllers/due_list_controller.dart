// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../data/business/due_list/due_list_model.dart';
import '../../../../../data/business/due_list/due_list_repo.dart';
import '../../../../../data/customer_demo.dart';

class DueListController extends GetxController
    with GetSingleTickerProviderStateMixin {
  final RxList<AcnooDemoCustomer> customerList =
      AcnooDemoCustomerList.demoCustomers.obs;

  final dueListRepo = DueListRepoSingleton.instance;

  RxBool isLoading = false.obs;
  Future<void> getSalesData() async {
    isLoading(true);
    bool complete = await dueListRepo.getDueList();
    complete ? isLoading(false) : isLoading(true);
  }

  //Filter By Frequency
  List<String> filterFrequency = [
    'Daily',
    'Weekly',
    'Monthly',
    'Yearly',
  ];
  RxString selectedFilterFrequency = ''.obs;

  //Tab Items
  late TabController tabController;

  List<String> partyRoles = <String>[
    "All Due",
    "Retailer",
    // "Supplier",
    "Dealer",
    "Wholesaler"
  ];

  RxList<DueData> dueList = <DueData>[].obs;

  //Search Functionality
  late final TextEditingController searchController = TextEditingController();
  RxBool foundDue = RxBool(false);

  //Group Due List by Party Type
  Map<String, List<DueData>> groupedDueList = {};
  void handleGroupingParties() {
    groupedDueList.clear();

    if (dueListRepo.dueListModel?.data != null) {
      groupedDueList.putIfAbsent(
          'All Due', () => dueListRepo.dueListModel?.data ?? <DueData>[]);
      for (var _dueData in dueListRepo.dueListModel!.data!) {
        String partyRole = switch (_dueData.party?.partyType) {
          "1" => "Supplier",
          "2" => "Dealer",
          "3" => "Retailer",
          "4" => "Wholesaler",
          _ => "Supplier",
        };

        groupedDueList.putIfAbsent(partyRole, () => <DueData>[]);
        groupedDueList[partyRole]!.add(_dueData);
      }
    }
    update();
    return;
  }

  int tabIndex = 0;

  num totalDueAmount = 0;
  void handleCalculate(int index) {
    var _currentList = groupedDueList[partyRoles[index]];

    num _dueAmount = _currentList?.fold(
            0,
            (previousValue, element) =>
                (previousValue ?? 0) + (element.payableDueAmount ?? 0)) ??
        0;

    totalDueAmount = _dueAmount;
  }

  @override
  void onInit() async {
    selectedFilterFrequency.value = filterFrequency.first;

    tabController = TabController(
      length: partyRoles.length,
      vsync: this,
    )..addListener(() {
        tabIndex = tabController.index;
        handleCalculate(tabIndex);
        update();
      });

    await getSalesData().then((value) {
      handleGroupingParties();
      handleCalculate(tabIndex);

      update();
    });
    super.onInit();
  }
}
