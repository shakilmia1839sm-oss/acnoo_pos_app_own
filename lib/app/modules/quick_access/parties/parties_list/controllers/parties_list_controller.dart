import 'package:electronics_pos/app/data/business/parties/parties_repo.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PartiesListController extends GetxController
    with GetSingleTickerProviderStateMixin {
  final partiesRepo = PartiesRepoSingleton.instance;

  RxBool isLoading = false.obs;

  Future<void> getParties() async {
    isLoading(true);
    bool complete = await partiesRepo.getPartiesList();
    complete ? isLoading(false) : isLoading(true);
  }

  late TabController tabController;
  List<String> roleList = <String>[
    "Supplier",
    "Dealer",
    "Retailer",
    "Wholesaler",
  ];

  @override
  void onInit() async {
    tabController = TabController(length: roleList.length + 1, vsync: this);

    await getParties().then((value) => update());
    super.onInit();
  }
}
