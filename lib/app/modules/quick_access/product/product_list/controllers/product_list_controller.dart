import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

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
    bool complete = await categoryRepo.getCategoryList();
    complete ? isLoading(false) : isLoading(true);

    //Other Product Data
    brandRepo.getBrandList();
    unitRepo.getUnitList();

    warehouseRepo.getWarehouseList();
    productColorRepo.getColorList();
    productSizeRepo.getSizeList();
  }

  late TabController tabController;

  //------------Product List Pagination Properties------------//
  final PagingController<int, Product> pagingController =
      PagingController(firstPageKey: 1);

  bool _isLastPage = false;
  late final TextEditingController searchController = TextEditingController();
  Future<List<Product>> getProductList(int pageKey) async {
    ProductsModel? _data;
    try {
      final result = await productsRepo.searchProductList(
        nextPage: pageKey.toString(),
        searchQuery: searchController.text,
      );

      if (result != null) {
        _data = result['data'] as ProductsModel;

        _isLastPage =
            _data.data?.products?.lastPage == _data.data?.products?.currentPage;
        return _data.data?.products?.data ?? [];
      }
    } catch (error) {
      print('Error fetching product list: $error');
    }
    return [];
  }

  Future<void> pagination({required int pageKey}) async {
    try {
      final newItems = await getProductList(pageKey);

      if (_isLastPage) {
        pagingController.appendLastPage(newItems);
      } else {
        final nextPageKey = pageKey + 1;
        pagingController.appendPage(newItems, nextPageKey);
      }
    } catch (error) {
      pagingController.error = error;
    }
  }
  //------------Product List Pagination Properties------------//

  @override
  void onInit() async {
    pagingController.addPageRequestListener(
      (pageKey) => pagination(pageKey: pageKey),
    );
    await getProductData().then((_) => update());

    super.onInit();
  }
}
