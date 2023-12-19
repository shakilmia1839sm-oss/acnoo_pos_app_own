import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../../../data/business/parties/parties_model.dart';
import '../../../../../data/business/parties/parties_repo.dart';
import '../../../../../widgets/helper_widgets/acnoo_filter_bottom_sheet.dart';

class PartiesListController extends GetxController {
  final partiesRepo = PartiesRepoSingleton.instance;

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

  Future<void> pagination({required int pageKey}) async {
    try {
      final newItems = await getPartiesList(pageKey);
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

    pagingController.itemList?.forEach((pagedParty) {
      if (!partiesRepo.partiesList.any((party) => pagedParty.id == party.id)) {
        partiesRepo.partiesList.add(pagedParty);
      }
    });
  }
  //------------Parties List Pagination Properties------------//

  @override
  void onInit() async {
    pagingController.addPageRequestListener(
      (pageKey) => pagination(pageKey: pageKey),
    );

    super.onInit();
  }
}
