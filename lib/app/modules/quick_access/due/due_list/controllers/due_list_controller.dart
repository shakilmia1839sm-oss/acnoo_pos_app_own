import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../data/business/due_list/due_list_repo.dart';

class DueListController extends GetxController {
  final dueListRepo = DueListRepoSingleton.instance;

  RxBool isLoading = false.obs;
  Future<void> getSalesData() async {
    isLoading(true);
    bool complete = await dueListRepo.getDueList();
    complete ? isLoading(false) : isLoading(true);
  }

  String? selectedFilter;
  //Filter By Frequency
  Map<String, dynamic> filters = <String, dynamic>{
    'All Parties': null,
    'Supplier': '1',
    'Dealer': '2',
    'Retailer': '3',
    'Wholesaler': '4',
  };

  //-----------Amount Calculation-----------//
  RxNum totalDue = RxNum(0);
  RxNum dueCollected = RxNum(0);
  //-----------Amount Calculation-----------//

  //Search Functionality
  late final TextEditingController searchController = TextEditingController();
  RxBool foundDue = RxBool(false);

  @override
  void onInit() async {
    await getSalesData().then((value) {
      update();
    });
    super.onInit();
  }
}
