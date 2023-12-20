import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../data/products/brands/brands_repo.dart';
import '../../../../../data/products/products/products_model.dart';
import '../../../../../data/products/products/products_repo.dart';
import '../../../../../data/products/category/categories_repo.dart';
import '../../../../../data/products/colors/colors_repo.dart';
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

    //Other Product Data
    brandRepo.getBrandList();
    unitRepo.getUnitList();

    warehouseRepo.getWarehouseList();
    productColorRepo.getColorList();
    productSizeRepo.getSizeList();

    complete ? isLoading(false) : isLoading(true);
  }

  late TabController tabController;

  List<String?> productCategory = [];
  void getProductCategories() {
    productCategory.clear();
    productCategory.add("All Products");
    for (var product in productsRepo.productList) {
      if (!productCategory.contains(product.productCategory?.name)) {
        productCategory.add(product.productCategory?.name);
      }
    }
  }

  void handleTabController() {
    tabController = TabController(
      length: productCategory.length,
      vsync: this,
    );
  }

  //---------Handle Search---------//
  RxList<Product> currentList = <Product>[].obs;
  final TextEditingController searchController = TextEditingController();
  RxList<Product> searchResults = <Product>[].obs;
  RxBool foundProduct = true.obs;
  void handleSearch({
    required String query,
    required List<Product> productList,
  }) {
    searchResults.clear();
    if (query.isNotEmpty) {
      productList.forEach((product) {
        if (product.name!.toLowerCase().contains(query.toLowerCase())) {
          searchResults.add(product);
        }
      });
    }
    update();
  }

  @override
  void onInit() async {
    await getProductData().then((_) {
      // handleGroupingProducts();
      getProductCategories();
      handleTabController();

      update();
    });

    super.onInit();
  }
}
