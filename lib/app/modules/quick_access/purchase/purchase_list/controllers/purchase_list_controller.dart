import 'package:electronics_pos/app/data/products/purchase/purchase_repo.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../data/products/purchase/purchase_list_model.dart';

class PurchaseListController extends GetxController
    with GetTickerProviderStateMixin {
  final purchaseRepo = PurchaseRepoSingleton.instance;

  RxBool isLoading = false.obs;
  Future<void> getPurchaseData() async {
    isLoading(true);
    bool complete = await purchaseRepo.getPurchaseData();
    complete ? isLoading(false) : isLoading(true);
  }

  late TabController tabController;

  void handleTabController() {
    tabController = TabController(
        length: groupedPurchaseList.keys.toList().length + 1, vsync: this);
  }

  //Filter By Frequency
  List<String> filterFrequency = [
    'Daily',
    'Weekly',
    'Monthly',
    'Yearly',
  ];
  RxString selectedFilterFrequency = ''.obs;

  //Tab Title
  List<String> tabTitle = [
    "Due Purchase",
    "Paid Purchase",
    "Return Purchase",
  ];

  Map<String, List<PurchaseData>> groupedPurchaseList = {};
  void handleGroupingPurchase() {
    groupedPurchaseList.clear();
    if (purchaseRepo.purchaseList?.data?.purchase?.data != null &&
        purchaseRepo.purchaseList!.data!.purchase!.data!.isNotEmpty) {
      for (var purchase in purchaseRepo.purchaseList!.data!.purchase!.data!) {
        String purchaseStatus =
            (purchase.dueAmount ?? 0) > 0 ? "Due Purchase" : "Paid Purchase";
        groupedPurchaseList.putIfAbsent(purchaseStatus, () => <PurchaseData>[]);
        groupedPurchaseList[purchaseStatus]!.add(purchase);
        print(groupedPurchaseList.keys);
        update();
      }
    }
  }

  Future<void> deletePurchase(int purchaseID) async {
    await Get.showOverlay(
      asyncFunction: () async {
        try {
          await purchaseRepo.deletePurchase(purchaseID);
          purchaseRepo.purchaseList?.data?.purchase?.data
              ?.removeWhere((product) => product.id == purchaseID);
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

  @override
  void onInit() async {
    selectedFilterFrequency.value = filterFrequency.first;

    await getPurchaseData().then((value) {
      handleGroupingPurchase();

      handleTabController();

      update();
    });

    super.onInit();
  }
}
