import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../../../data/products/purchase/purchase_list_model.dart';
import '../../../../../data/products/purchase/purchase_repo.dart';

class PurchaseListController extends GetxController
    with GetTickerProviderStateMixin {
  final purchaseRepo = PurchaseRepoSingleton.instance;

  RxBool isLoading = false.obs;
  Future<void> getPurchaseData() async {
    isLoading(true);
    bool complete = false;
    await loadMorePurchase(loadNew: true).then(
        (value) => complete = true); //await purchaseRepo.getPurchaseData();
    complete ? isLoading(false) : isLoading(true);

    print(isLoading);
  }

  late TabController tabController;

  void handleTabController() {
    tabController = TabController(length: tabTitle.length, vsync: this);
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
    "All Purchase",
    "Due Purchase",
    "Paid Purchase",
    "Return Purchase",
  ];

  late final TextEditingController searchController = TextEditingController();
  String? fromDate;
  String? toDate;
  int? pageNumber = 1;
  Future<bool> loadMorePurchase({bool loadNew = false}) async {
    print("GetDataCall$pageNumber");

    try {
      if (loadNew) {
        purchaseRepo.purchaseLists.clear();
        pageNumber = 1;
      }

      final result = await purchaseRepo.searchPurchaseList(
        nextPage: pageNumber?.toString(),
        searchQuery: searchController.text,
        fromDate: fromDate,
        toDate: toDate,
      );

      final data = result?['data'];
      final newData = data?.data?.purchase?.data ?? [];

      // Check for duplicates and only add new data
      final uniqueData = newData.where((newItem) => !purchaseRepo.purchaseLists
          .any((existingItem) => existingItem.id == newItem.id));

      purchaseRepo.purchaseLists.addAll(uniqueData);

      pageNumber = (data?.data?.purchase?.currentPage ?? 0) + 1;

      if ((data?.data?.purchase?.lastPage ?? 0) < pageNumber!) {
        pageNumber = null;
        return false;
      }

      update();
      return true; // More items can be loaded
    } catch (error) {
      print("Error loading more data: $error");
      return false; // An error occurred
    }
  }

  //Pagination
  final int pageSize = 5;
  final PagingController<int, PurchaseData> pagingController =
      PagingController(firstPageKey: 1);

  Future<List<PurchaseData>> getPurchaseList(int pageKey) async {
    final result = await purchaseRepo.searchPurchaseList(
      nextPage: pageKey.toString(),
      searchQuery: searchController.text,
    );

    if (result != null) {
      var _data = result['data'] as PurchaseListModel;

      var _pList = _data.data?.purchase?.data;
      if (_pList != null) {
        return _pList;
      } else {
        return [];
      }
    }
    return [];
  }

  Future<void> pagination({required int pageKey}) async {
    try {
      final newItems = await getPurchaseList(pageKey);

      final isLastPage = newItems.length < 5;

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

    pagingController.addPageRequestListener(
      (pageKey) => pagination(pageKey: pageKey),
    );

    await getPurchaseData().then((value) {
      loadMorePurchase(loadNew: true);
      handleTabController();

      update();
    });

    super.onInit();
  }
}
