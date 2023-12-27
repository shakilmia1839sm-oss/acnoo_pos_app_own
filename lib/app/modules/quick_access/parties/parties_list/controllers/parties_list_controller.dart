import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../../../data/business/parties/parties_model.dart';
import '../../../../../data/business/parties/parties_repo.dart';
import '../../../../../widgets/helper_widgets/acnoo_filter_bottom_sheet.dart';

class PartiesListController extends GetxController {
  final partiesRepo = PartiesRepoSingleton.instance;
  var partyList = RxList<Party>([]);
  var searchedPartyList = RxList<Party>([]);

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
  var pageNumber = 1.obs;
  var isLastPage = false.obs;
  var scrollController = ScrollController();

  pagination() {
    scrollController.addListener(() {
      if (scrollController.position.maxScrollExtent ==
              scrollController.position.pixels &&
          !isLastPage.value) {
        pageNumber++;
        getPartiesPages();
        update();
      }
    });
  }

  Future<void> getParties() async {
    isLoading(true);
    partyList.clear();
    try {
      final result = await partiesRepo.fetchParties(nextPage: "0");
      if (result.data?.parties?.currentPage == result.data?.parties?.lastPage) {
        isLastPage(true);
      } else {
        isLastPage(false);
      }
      pageNumber.value = 1;
      partyList.addAll(result.data?.parties?.data ?? []);
      partyList.refresh();
      isLoading(false);
      update();
    } catch (error) {
      print('Error fetching Parties list: $error');
      isLoading(false);
    }
  }

  Future<void> getSearchedParties(String query) async {
    isLoading(true);
    partyList.clear();
    try {
      final result =
          await partiesRepo.fetchParties(nextPage: "0", searchQuery: query);
      partyList.addAll(result.data?.parties?.data ?? []);
      partyList.refresh();
      isLoading(false);
      update();
    } catch (error) {
      print('Error fetching Parties list: $error');
      isLoading(false);
    }
  }

  Future<void> getPartiesPages() async {
    isLoading(true);
    try {
      final result =
          await partiesRepo.fetchParties(nextPage: pageNumber.value.toString());
      if (result.data?.parties?.currentPage == result.data?.parties?.lastPage) {
        isLastPage(true);
      }
      partyList.addAll(result.data?.parties?.data ?? []);
      partyList.refresh();
      isLoading(false);
      update();
    } catch (error) {
      print('Error fetching Parties list: $error');
      isLoading(false);
    }
  }

  //------------Parties List Filter Properties------------//
  late final TextEditingController searchController = TextEditingController();
  final int pageSize = 4;
  String? selectedFilter;

  List<AcnooCustomFilters> filters = [
    AcnooCustomFilters(
      title: 'Sales Type*',
      filters: {
        'All Parties': null,
        'Supplier': '1',
        'Dealer': '2',
        'Retailer': '3',
        'Wholesaler': '4',
      },
    ),
  ];
  //------------Parties List Filter Properties------------//

  //------------Parties List Pagination Properties------------//
  final PagingController<int, Party> pagingController =
      PagingController(firstPageKey: 1);

  Future<List<Party>> getPartiesList(int pageKey) async {
    try {
      final result = await partiesRepo.searchPartiesList(
        nextPage: pageKey.toString(),
        searchQuery: searchController.text,
        filter: selectedFilter,
      );

      if (result != null) {
        var _data = result['data'] as PartiesModel;

        return _data.data?.parties?.data ?? [];
      }
    } catch (error) {
      print('Error fetching Parties list: $error');
    }

    return [];
  }

  // Future<void> pagination({required int pageKey}) async {
  //   try {
  //     final newItems = await getPartiesList(pageKey);
  //     final isLastPage = newItems.length < pageSize;
  //
  //     if (isLastPage) {
  //       pagingController.appendLastPage(newItems);
  //     } else {
  //       final nextPageKey = pageKey + 1;
  //       pagingController.appendPage(newItems, nextPageKey);
  //     }
  //   } catch (error) {
  //     pagingController.error = error;
  //   }
  //
  //   pagingController.itemList?.forEach((pagedParty) {
  //     if (!partiesRepo.partiesList.any((party) => pagedParty.id == party.id)) {
  //       partiesRepo.partiesList.add(pagedParty);
  //     }
  //   });
  // }
  //------------Parties List Pagination Properties------------//

  @override
  void onInit() async {
    getParties();
    pagination();

    super.onInit();
  }
}
