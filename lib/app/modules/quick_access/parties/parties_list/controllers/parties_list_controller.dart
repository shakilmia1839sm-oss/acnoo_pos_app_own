import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:intl/intl.dart';

import '../../../../../data/business/parties/parties_repo.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../data/business/parties/parties_model.dart';

class PartiesListController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late TabController tabController;
  List<String> roleList = <String>[
    "Supplier",
    "Dealer",
    "Retailer",
    "Wholesaler",
  ];

  final partiesRepo = PartiesRepoSingleton.instance;

  Map<String, List<Party>> groupedParties = {};
  void handleGroupingParties() {
    groupedParties.clear();
    for (var party in partiesRepo.partiesList) {
      String partyRole = switch (party.partyType) {
        "1" => "Supplier",
        "2" => "Dealer",
        "3" => "Retailer",
        "4" => "Wholesaler",
        _ => "Supplier",
      };

      groupedParties.putIfAbsent(partyRole, () => <Party>[]);
      groupedParties[partyRole]!.add(party);
    }
    update();
  }

  List<Party> getSingleCategory(String partyRole) {
    List<Party> tempList = groupedParties[partyRole] ?? [];
    return tempList;
  }

  RxList<Party> currentList = <Party>[].obs;
  // Method for updating the product list based on the selected category
  void updatePartyList(int tabIndex) {
    if (tabIndex == 0) {
      currentList(partiesRepo.partiesList);
    } else {
      String currentTab = roleList[tabIndex - 1];
      currentList(getSingleCategory(currentTab));
    }
    update();
  }

  //--------Handle Search---------//
  RxList<Party> searchResults = <Party>[].obs;
  void handleSearch({
    required String query,
    required List<Party> partyList,
  }) {
    searchResults.clear();
    if (query.isNotEmpty) {
      partyList.forEach((party) {
        if (party.name!.toLowerCase().contains(query)) {
          searchResults.add(party);
        }
      });
    }
    update();
  }

  //--------Get Parties Data---------//
  RxBool isLoading = false.obs;
  Future<void> getParties() async {
    isLoading(true);
    bool complete = await partiesRepo.getPartiesList();
    complete ? isLoading(false) : isLoading(true);
  }

//------------Sales List Filter Properties------------//
  late final TextEditingController searchController = TextEditingController();
  final int pageSize = 4;
  String? fromDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
  String? toDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
  String? selectedFilter;
  //------------Sales List Filter Properties------------//

  //------------Sales List Pagination Properties------------//
  final PagingController<int, Party> pagingController =
      PagingController(firstPageKey: 1);

  Future<List<Party>> getSalesList(int pageKey) async {
    try {
      final result = await partiesRepo.searchPartiesList(
        nextPage: pageKey.toString(),
        searchQuery: searchController.text,
        fromDate: fromDate,
        toDate: toDate,
        filter: selectedFilter,
      );

      if (result != null) {
        var _data = result['data'] as PartiesModel;

        return _data.data?.parties?.data ?? [];
      }
    } catch (error) {
      print('Error fetching Sales list: $error');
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

  @override
  void onInit() async {
    currentList(partiesRepo.partiesList);
    tabController = TabController(length: roleList.length + 1, vsync: this)
      ..addListener(() {
        searchResults.clear();
        updatePartyList(tabController.index);
        handleSearch(query: searchController.text, partyList: currentList);
      });

    await getParties().then((value) {
      handleGroupingParties();
      update();
    });
    update();

    super.onInit();
  }
}
