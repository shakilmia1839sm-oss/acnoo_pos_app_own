import 'package:electronics_pos/app/data/user_info/user_info_repo.dart';
import 'package:electronics_pos/app/widgets/generate_pdf.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../../data/products/category/categories_repo.dart';
import '../../../../../data/products/products/products_model.dart';
import '../../../../../data/products/products/products_repo.dart';

class StockListController extends GetxController {
  final productsRepo = ProductRepoSingleton.instance;
  final categoryRepo = ProductCategoriesRepoSingleton.instance;
  final userRepo = UserInfoRepoSingleton.instance;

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

  getPdfStockReport() async {
    List<List<String>> stockReport = [
      [
        'S.L',
        'Name',
        'Category',
        'Sale Price',
        'Purchase Price',
        'Stock Value',
        'Stock',
        'Status'
      ]
    ];
    // List<String> tableHeader = [
    //   'S.L', 'Name', 'Category', 'Sale Price', 'Purchase Price', 'Stock Value', 'Stock', 'Status'
    // ];
    for (int i = 0; i < showableList.length; i++) {
      {
        stockReport.add([
          (i+1).toString(),
          showableList[i].name!,
          showableList[i].productCategory!.name!,
          showableList[i].salePrice.toString(),
          showableList[i].purchasePrice.toString(),
          (showableList[i].quantity! * showableList[i].purchasePrice!)
              .toString(),
          showableList[i].quantity!.toInt().toString(),
          showableList[i].quantity!.toInt() == 0 ? "Out Of Stock" : "In Stock"
        ]);
      }
    }
    var data = await generateStockReportPdf(stockReport: stockReport,shopname: userRepo.userInfo?.business?.name ?? "N/A");
    await Share.shareXFiles([XFile(data)], text: 'Stock Report');
  }

  late final TextEditingController searchController = TextEditingController();
  RxBool foundStock = RxBool(false);

  RxInt lowStockValue = RxInt(0);
  RxNum stockValue = RxNum(0);

  void handleOverviewCalculation(List<Product> currentList) {
    List<num> lowStockProducts = [];
    List<num> productPrices = [];

    for (var product in showableList) {
      if (product.lowQuantity! >= product.quantity!) {
        lowStockProducts.add(product.id!);
      }

      if (product.quantity! > 0) {
        productPrices.add(((product.salePrice ?? 0) * (product.quantity ?? 0)));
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
