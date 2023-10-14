import 'package:electronics_pos/app/data/products/products/products_model.dart';
import 'package:electronics_pos/app/data/products/products/products_repo.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../data/products/brands/brands_repo.dart';
import '../../../../../data/products/category/categories_repo.dart';
import '../../../../../data/products/colors/colors_repo.dart';
import '../../../../../data/products/sizes/sizes_repo.dart';
import '../../../../../data/products/units/units_repo.dart';
import '../../../../../data/products/warehouse/warehouse_repo.dart';

class ProductListController extends GetxController
    with GetSingleTickerProviderStateMixin {
  Map<String, String> popupMenuOptions = {
    "Category List": '/category-list',
    "Brand List": '/brand-list',
    "Unit List": '/unit-list',
    "Warehouse List": "/warehouse-list",
  };

  RxBool foundProduct = true.obs;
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
        await categoryRepo.getCategoryList() &&
        await brandRepo.getBrandList() &&
        await unitRepo.getUnitList() &&
        await warehouseRepo.getWarehouseList() &&
        await productColorRepo.getColorList() &&
        await productSizeRepo.getSizeList();

    complete ? isLoading(false) : isLoading(true);
  }

  RxList<Product> currentList = <Product>[].obs;
  // Method for updating the product list based on the selected category
  void updateProductList(int tabIndex) {
    if (tabIndex == 0) {
      currentList(productsRepo.productList);
    } else {
      String currentTab = groupedProducts.keys.toList()[tabIndex - 1];
      currentList(getSingleCategory(currentTab));
    }
    update();
  }

  List<Product> getSingleCategory(String categoryName) {
    List<Product> tempList = groupedProducts[categoryName] ?? [];
    return tempList;
  }

  late TabController tabController;
  // RxList<ProductCategory> productCategory = <ProductCategory>[].obs;

  //--------Group Products By Category ID--------//
  Map<String, List<Product>> groupedProducts = {};
  void handleGroupingProducts() {
    groupedProducts.clear();
    // groupedProducts.putIfAbsent("All Products", () => productsRepo.productList);

    for (var product in productsRepo.productList) {
      String categoryID = product.productCategory?.name ?? "";
      groupedProducts.putIfAbsent(categoryID, () => <Product>[]);
      groupedProducts[categoryID]!.add(product);
      print(groupedProducts.keys);
      update();
    }
  }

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

  //---------Handle Search---------//
  final TextEditingController searchController = TextEditingController();
  RxList<Product> searchResults = <Product>[].obs;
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
      tabController = TabController(
        length: productCategory.length,
        vsync: this,
      );
      update();
    });

    super.onInit();
  }

  // @override
  // void onReady() {
  //   currentList(productsRepo.productList);
  //   tabController.addListener(() {
  //     // searchResults.clear();
  //     // updateProductList(tabController.index);
  //     // handleSearch(query: searchController.text, productList: currentList);
  //   });
  //   super.onReady();
  // }
}
