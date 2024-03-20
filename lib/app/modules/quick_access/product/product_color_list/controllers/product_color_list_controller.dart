import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../data/products/colors/colors_repo.dart';
import '../../../../../data/products/colors/colors_model.dart' as pCm;

class ProductColorListController extends GetxController {
  final productColorRepo = ProductColorRepoSingleton.instance;
  RxBool isLoading = false.obs;

  Future<void> getColors() async {
    isLoading(true);
    bool complete = await productColorRepo.getColorList();
    complete ? isLoading(false) : isLoading(true);
  }

  Future<void> deleteColor(int colorID) async {
    await Get.showOverlay(
      asyncFunction: () async {
        try {
          await productColorRepo.deleteColor(colorID);
          productColorRepo.productColor
              .removeWhere((brand) => brand.id == colorID);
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

  List<pCm.ProductColor> productColorList = <pCm.ProductColor>[];
  late final searchController = TextEditingController();
  void handleSearch({String? query}) {
    productColorList.clear();

    if (query == null || query.isEmpty) {
      // If no query is provided, add all colors
      productColorList.addAll(productColorRepo.productColor);
      return update();
    }

    String _trimmedQuery = query.trim().toLowerCase();

    var _foundList = productColorRepo.productColor.where((element) {
      var _nameFilter =
          element.name?.trim().toLowerCase().contains(_trimmedQuery) ?? false;

      var _hexCodeFilter =
          element.hexCode?.trim().toLowerCase().contains(_trimmedQuery) ??
              false;

      return (_nameFilter || _hexCodeFilter);
    }).toList();

    productColorList.addAll(_foundList);
    return update();
  }

  @override
  void onInit() async {
    await getColors().then((_) => handleSearch()).then((_) => update());
    super.onInit();
  }
}
