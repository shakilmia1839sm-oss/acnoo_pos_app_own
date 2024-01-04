import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../../data/products/category/categories_repo.dart';
import '../../../../../data/products/products/products_model.dart';
import '../../../../../data/products/products/products_repo.dart';

class StockListController extends GetxController {
  final productsRepo = ProductRepoSingleton.instance;
  final categoryRepo = ProductCategoriesRepoSingleton.instance;

  final TextEditingController fromDateController = TextEditingController();
  final TextEditingController toDateController = TextEditingController();

  List<String> filterByCategory = [];
  RxString selectedFilterByCategory = ''.obs;

  List<Product> showableList = [];
  void handleCurrentList(String? category) {
    showableList.clear();
    if (category != null) {
      if (category == "All Categories") {
        showableList.addAll(productsRepo.productList);
      } else {
        for (var product in productsRepo.productList) {
          showableList.addIf(
              product.productCategory?.name?.contains(category), product);
        }
      }
    }
    handleOverviewCalculation(showableList);
  }

  //-------Get Product List From Repo------//
  RxBool isLoading = false.obs;
  Future<void> getProductData() async {
    isLoading(true);
    bool complete = await productsRepo.getProductList() &&
        await categoryRepo.getCategoryList();
    complete ? isLoading(false) : isLoading(true);
  }

  late final TextEditingController searchController = TextEditingController();
  RxBool foundStock = RxBool(false);

  RxInt lowStockValue = RxInt(0);
  RxDouble stockValue = RxDouble(0);

  void handleOverviewCalculation(List<Product> currentList) {
    List<num> lowStockProducts = [];
    List<double> productPrices = [];

    for (var product in showableList) {
      if (product.lowQuantity! >= product.quantity!) {
        lowStockProducts.add(product.id!);
      }

      if (product.quantity! > 0) {
        productPrices
            .add((product.purchasePrice! * product.quantity!).toDouble());
      }
    }

    double totalStockValue = productPrices.fold(
        0, (previousValue, element) => previousValue + element);

    lowStockValue(lowStockProducts.length);
    stockValue(totalStockValue);
  }

  @override
  void onInit() async {
    fromDateController.text = DateFormat('dd MMM yyyy')
        .format(DateTime.now().subtract(Duration(days: 2)));

    toDateController.text = DateFormat('dd MMM yyyy').format(DateTime.now());

    await getProductData().then((value) {
      filterByCategory.add("All Categories");
      for (var category in categoryRepo.categories) {
        if (!filterByCategory.contains(category.name)) {
          filterByCategory.add(category.name);
        }
      }
      selectedFilterByCategory(filterByCategory.first);

      handleCurrentList(selectedFilterByCategory.value);
      handleOverviewCalculation(showableList);
      update();
    });
    super.onInit();
  }
}
