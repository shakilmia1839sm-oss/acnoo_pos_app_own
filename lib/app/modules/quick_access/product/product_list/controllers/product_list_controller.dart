import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../services/language/lang_keys.dart';
import '../../../../../data/products/brands/brands_repo.dart';
import '../../../../../data/products/capacity/capacity_repo.dart';
import '../../../../../data/products/category/categories_repo.dart';
import '../../../../../data/products/colors/colors_repo.dart';
import '../../../../../data/products/product_brand_model/product_brand_model_repo.dart';
import '../../../../../data/products/products/products_model.dart'
    as productsModel;
import '../../../../../data/products/products/products_repo.dart';
import '../../../../../data/products/sizes/sizes_repo.dart';
import '../../../../../data/products/types/types_repo.dart';
import '../../../../../data/products/units/units_repo.dart';
import '../../../../../data/products/warehouse/warehouse_repo.dart';
import '../../../../../data/products/warranty/warranty_repo.dart';
import '../../../../../data/products/weight/weight_repo.dart';

class ProductListController extends GetxController
    with GetTickerProviderStateMixin {
  Map<String, String> popupMenuOptions = {
    LangKeys.categoryList.tr: '/category-list',
    LangKeys.brandList.tr: '/brand-list',
    LangKeys.unitList.tr: '/unit-list',
    LangKeys.wareHouseList.tr: "/warehouse-list",
    LangKeys.colorList.tr: '/product-color-list',
    LangKeys.sizeList.tr: '/product-size-list',
    LangKeys.capacityList.tr: '/product-capacity-list',
    LangKeys.weightList.tr: '/product-weight-list',
    LangKeys.typeList.tr: '/product-type-list',
    LangKeys.warrantyList.tr: '/product-warranty-list'
  };

  final productsRepo = ProductRepoSingleton.instance;
  final categoryRepo = ProductCategoriesRepoSingleton.instance;
  final brandRepo = BrandRepositorySingleton.instance;
  final brandModelRepo = ProductBrandModelRepositorySingleton.instance;
  final unitRepo = UnitRepositorySingleton.instance;
  final warehouseRepo = WarehouseRepository.getInstance();
  final productColorRepo = ProductColorRepoSingleton.getInstance();
  final productSizeRepo = ProductSizeRepoSingleton.getInstance();
  final productWeightRepo = ProductWeightRepoSingleton.instance;
  final productCapacityRepo = ProductCapacityRepoSingleton.instance;
  final productTypeRepo = ProductTypeRepoSingleton.instance;
  final productWarrantyRepo = ProductWarrantyRepoSingleton.instance;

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
    productWeightRepo.getWeightList();
    productTypeRepo.getTypeList();
    productCapacityRepo.getCapacityList();
  }

  late TabController tabController;

  //-------Handle Search & Filter------//
  late final TextEditingController searchController = TextEditingController();
  RxBool foundProduct = RxBool(false);
  RxList<productsModel.Product> productList = RxList(<productsModel.Product>[]);

  Rx<int?> selectedCategoryFilter = Rx<int?>(-1);
  void filterProducts({int? categoryID}) {
    List<productsModel.Product> _filteredList;

    if (categoryID == null || categoryID < 0) {
      _filteredList = productsRepo.productList;
    } else {
      _filteredList = productsRepo.productList
          .where((element) => element.productCategoryId == categoryID)
          .toList();
    }

    productList.clear();
    productList.addAll(_filteredList.reversed);
    handleSearch(query: searchController.text);
  }

  void handleSearch({String? query}) {
    productList.clear();
    bool _filtering = selectedCategoryFilter.value != null &&
        selectedCategoryFilter.value! > 0;

    if (!_filtering && (query == null || query.isEmpty)) {
      // If no category is selected and no query is provided, add all products
      productList.addAll(productsRepo.productList);
      return update();
    }

    String _trimmedQuery = query?.trim().toLowerCase() ?? '';

    final _foundList = productsRepo.productList.where((element) {
      final _categoryFilter = _filtering
          ? element.productCategoryId == selectedCategoryFilter.value
          : true;

      final _nameFilter =
          element.name?.trim().toLowerCase().contains(_trimmedQuery) ?? false;

      final _pCategorynameFilter = element.productCategory?.name
              ?.trim()
              .toLowerCase()
              .contains(_trimmedQuery) ??
          false;

      final _skuCodeFilter =
          element.skuCode?.trim().toLowerCase().contains(_trimmedQuery) ??
              false;

      final _pBrandFilter =
          element.brand?.name?.trim().toLowerCase().contains(_trimmedQuery) ??
              false;

      final _pModelFilter =
          element.pModel?.name?.trim().toLowerCase().contains(_trimmedQuery) ??
              false;

      return _categoryFilter &&
          (_nameFilter ||
              _skuCodeFilter ||
              _pModelFilter ||
              _pBrandFilter ||
              _pCategorynameFilter);
    }).toList();

    productList.addAll(_foundList);
    update();
  }
  //-------Handle Search & Filter------//

  @override
  void onInit() async {
    await getProductData().then((_) => handleSearch()).then((_) => update());
    super.onInit();
  }
}
