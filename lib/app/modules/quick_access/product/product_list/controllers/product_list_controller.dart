import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../data/products/brands/brands_repo.dart';
import '../../../../../data/products/category/categories_repo.dart';
import '../../../../../data/products/colors/colors_repo.dart';
import '../../../../../data/products/products/products_model.dart'
    as productsModel;
import '../../../../../data/products/products/products_repo.dart';
import '../../../../../data/products/sizes/sizes_repo.dart';
import '../../../../../data/products/units/units_repo.dart';
import '../../../../../data/products/warehouse/warehouse_repo.dart';

class ProductListController extends GetxController
    with GetTickerProviderStateMixin {
  Map<String, String> popupMenuOptions = {
    "Category List": '/category-list',
    "Brand List": '/brand-list',
    "Unit List": '/unit-list',
    "Warehouse List": "/warehouse-list",
    "Color List": '/product-color-list',
    "Size List": '/product-size-list',
    "Capacity List": '/product-capacity-list',
    "Weight List": '/product-weight-list',
    "Type List": '/product-type-list',
    "Warranty List": '/product-warranty-list'
  };

  final productsRepo = ProductRepoSingleton.instance;
  final categoryRepo = ProductCategoriesRepoSingleton.instance;
  final brandRepo = BrandRepositorySingleton.instance;
  final unitRepo = UnitRepositorySingleton.instance;
  final warehouseRepo = WarehouseRepoSingleton.instance;
  final productColorRepo = ProductColorRepoSingleton.instance;
  final productSizeRepo = ProductSizesRepoSingleton.instance;

  //-------Get Product List From Repo------//
  RxBool isLoading = false.obs;
  Future<void> getProductData() async {
    isLoading(true);
    bool complete = await productsRepo.getProductList() &&
        await categoryRepo.getCategoryList();
    complete ? isLoading(false) : isLoading(true);

    //Other Product Data
    brandRepo.getBrandList();
    unitRepo.getUnitList();

    warehouseRepo.getWarehouseList();
    productColorRepo.getColorList();
    productSizeRepo.getSizeList();
  }

  late TabController tabController;

  //-------Handle Search & Filter------//
  late final TextEditingController searchController = TextEditingController();
  RxBool foundProduct = RxBool(false);
  RxList<productsModel.Product> productList = RxList(<productsModel.Product>[]);

  Rx<int?> selectedCategoryFilter = Rx<int?>(-1);
  List<productsModel.Product> filterProducts({int? categoryID}) {
    var _filteredList = productsRepo.productList
        .where(
          (element) => element.productCategoryId == categoryID,
        )
        .toList()
        .reversed
        .toList();
    return _filteredList;
  }

  void handleSearch({String? query}) {
    productList.clear();
    if (query == null || query.isEmpty) {
      productList.addAll(productsRepo.productList);
      return;
    }

    String _trimmedQuery = query.trim().toLowerCase();

    var _foundList = productsRepo.productList.where((element) {
      var _foundProduct = (element.name
                  ?.trim()
                  .toLowerCase()
                  .contains(_trimmedQuery) ??
              false) ||
          (element.skuCode?.trim().toLowerCase().contains(_trimmedQuery) ??
              false) ||
          (element.pModel?.name?.trim().toLowerCase().contains(_trimmedQuery) ??
              false);

      return _foundProduct;
    }).toList();

    productList(_foundList);
    return update();
  }

  //-------Handle Search & Filter------//

  @override
  void onInit() async {
    await getProductData().then((_) {
      handleSearch();
      update();
    });

    super.onInit();
  }
}
