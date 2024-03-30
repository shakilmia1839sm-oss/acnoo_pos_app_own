import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../../../core/helpers/extensions.dart';
import '../../../../../../services/api_services/api_const.dart';
import '../../../../../data/business/business_settings/business_settings_repo.dart';
import '../../../../../data/products/brands/brands_repo.dart';
import '../../../../../data/products/capacity/capacity_repo.dart';
import '../../../../../data/products/category/categories_repo.dart';
import '../../../../../data/products/colors/colors_repo.dart';
import '../../../../../data/products/product_brand_model/product_brand_model_model.dart'
    as brandModel;
import '../../product_list/controllers/product_list_controller.dart';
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
import '../../../../../shared_controller/image_picker_controller.dart';
import '../../../../../widgets/common_widgets.dart';

class AddNewProductController extends GetxController {
  //----------API Data Providers---------//
  final productRepo = ProductRepoSingleton.instance;
  final categoryRepo = ProductCategoriesRepoSingleton.instance;
  final brandRepo = BrandRepositorySingleton.instance;
  final brandModelRepo = ProductBrandModelRepositorySingleton.instance;
  final unitRepo = UnitRepositorySingleton.instance;
  final warehouseRepo = WarehouseRepoSingleton.instance;
  final productColorRepo = ProductColorRepoSingleton.getInstance();
  final productSizeRepo = ProductSizeRepoSingleton.getInstance();
  final productWeightRepo = ProductWeightRepoSingleton.instance;
  final productCapacityRepo = ProductCapacityRepoSingleton.instance;
  final productTypeRepo = ProductTypeRepoSingleton.instance;
  final productWarrantyRepo = ProductWarrantyRepoSingleton.instance;

  RxBool isLoading = false.obs;
  Future<void> fetchRepoData() async {
    isLoading(true);

    // Loading Repos that are required immediately
    bool isComplete = await categoryRepo.getCategoryList();
    isComplete ? isLoading(false) : isLoading(true);
    update();

    await brandModelRepo.getProductBrandModelList();
    await brandRepo.getBrandList();
    await unitRepo.getUnitList();
    await warehouseRepo.getWarehouseList();
    await productWeightRepo.getWeightList();
    await productSizeRepo.getSizeList();
    await productTypeRepo.getTypeList();
    await productSizeRepo.getSizeList();
    await productWarrantyRepo.getWarrantyList();
    update();
  }
  //----------API Data Providers---------//

  //-----------Providers----------//
  final imagePickerController = Get.put(AcnooImagePickerController());
  final businessSettings = Get.find<BusinessSettingsRepository>();

  Future<void> handleSavingSettings({
    required bool isOpened,
    Function(String error)? onError,
  }) async {
    if (!isOpened) {
      try {
        String? _savedSettings = await businessSettings.updateBusinessSettings(
          settingsType: ABSettingsType.PRODUCT,
          settings: drawerSettings,
        );

        if (_savedSettings != null) {
          await onError?.call(_savedSettings);
        }
      } catch (error) {
        await onError?.call(
          'An unexpected error occurred while saving settings.',
        );
      }
    }
  }
  //-----------Providers----------//

  final apiConf = AcnooAppApi();

  //----------UI Props---------//
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  int currentTab = 0;
  //----------UI Props---------//

  //----------Product Image Picker----------//
  RxList<File?> productImages = <File?>[].obs;
  Future<void> addProductImage(bool isCamera) async {
    if (isCamera) {
      final File? image = await imagePickerController.cameraImage();
      if (image != null) {
        productImages.add(image);
      }
    } else {
      final File? image = await imagePickerController.galleryImage();
      if (image != null) {
        productImages.add(image);
      }
    }
    update();
  }
  //----------Product Image Picker----------//

  //-------------Product Editing Functions-------------//
  bool isEditMode = false;
  bool isInhouse = false;
  productsModel.Product? editProductValue;
  RxList<String> oldImages = <String>[].obs;
  Future<void> checkIfEditMode(bool mode) async {
    if (!mode) return;

    final _data = Get.arguments?['editProductValue'];
    if (_data == null || _data is! productsModel.Product) return;
    editProductValue = _data;
    final _dateFormat = 'dd/MM/yyyy';

    // Assign text field's data
    productNameController.text = _data.name ?? '';
    articleCodeController.text = _data.skuCode ?? '';
    manufactureController.text = _data.manufacturer ?? '';
    descriptionController.text = _data.description ?? '';
    if (_data.expireDate != null) {
      expireDateController.text =
          DateFormat(_dateFormat).format(_data.expireDate!);
    }
    if (_data.manufacturerDate != null) {
      manufacturingDateController.text =
          DateFormat(_dateFormat).format(_data.manufacturerDate!);
    }
    oldImages.addAll(_data.image ?? []);

    // Assign Product Type Related data
    bool _isStandard = _data.productType == productsModel.ProductType.Standard;
    selectedProductType(_data.productType);
    final _pStock = _data.productStocks;

    if (_pStock != null && _pStock.isNotEmpty) {
      if (_isStandard) {
        isInhouse = _pStock.any((element) => element.warehouseId == null);

        final element = isInhouse
            ? _pStock.firstWhereOrNull((_e) => _e.warehouseId == null)
            : _pStock.lastOrNull;

        if (!isInhouse && element != null) {
          await warehouseRepo.getWarehouseList().then(
                (_) => selectedWarehouse(element.warehouseId),
              );
        }

        final _isPercentDiscount =
            element?.discountType?.trim().toLowerCase() != "fixed";

        productQtyController.text = element?.quantity?.addCommaSeparator ?? '';
        freeQtyController.text = element?.freeQuantity?.addCommaSeparator ?? '';
        lowStockController.text = element?.lowQuantity?.addCommaSeparator ?? '';

        serialNumbers = element?.serialNo ?? [];
        freeSerialNumbers = element?.freeSerialNo ?? [];

        purchasePriceController.text =
            element?.purchasePrice?.addCommaSeparator ?? '';

        salesPriceController.text = element?.unitPrice?.addCommaSeparator ?? '';

        discountController.text = (_isPercentDiscount
                ? element?.discountInPercent?.addCommaSeparator
                : element?.discount?.addCommaSeparator) ??
            '';

        selectedDiscountType(element?.discountType);

        dealerPriceController.text =
            element?.dealerPrice?.addCommaSeparator ?? '';

        wholeSalePriceController.text =
            element?.wholesalePrice?.addCommaSeparator ?? '';
      } else {
        await Future.forEach(
          _pStock,
          (pStock) async {
            final _color = await productColorRepo.getColorList().then(
                  (_) => productColorRepo.productColor.firstWhereOrNull(
                    (pColor) => pColor.id == pStock.colorId,
                  ),
                );
            final _size = await productSizeRepo.getSizeList().then(
                  (_) => productSizeRepo.productSize.firstWhereOrNull(
                    (pSize) => pSize.id == pStock.sizeId,
                  ),
                );
            final _weight = await productWeightRepo.getWeightList().then(
                  (_) => productWeightRepo.productWeights.firstWhereOrNull(
                    (pWeight) => pWeight.id == pStock.weightId,
                  ),
                );
            final _capacity = await productCapacityRepo.getCapacityList().then(
                  (_) => productCapacityRepo.productCapacitys.firstWhereOrNull(
                    (pCapacity) => pCapacity.id == pStock.capacityId,
                  ),
                );
            final _type = await productTypeRepo.getTypeList().then(
                  (_) => productTypeRepo.productTypes.firstWhereOrNull(
                    (pType) => pType.id == pStock.typeId,
                  ),
                );
            final _warehouse = await warehouseRepo.getWarehouseList().then(
                  (_) => warehouseRepo.warehouseList.firstWhereOrNull(
                    (pWarehouse) => pWarehouse.id == pStock.warehouseId,
                  ),
                );

            bool _isPercentDiscount =
                pStock.discountType?.trim().toLowerCase() != 'fixed';

            variationList.add(
              productsModel.CustomVariation(
                id: variationList.length + 1,
                color: _color,
                size: _size,
                weight: _weight,
                capacity: _capacity,
                type: _type,
                warehouse: _warehouse,
                serialNo: pStock.serialNo,
                freeSerialNo: pStock.freeSerialNo,
                quantity: pStock.quantity ?? 0,
                freeQuantity: pStock.freeQuantity,
                lowQuantity: pStock.lowQuantity,
                purchasePrice: pStock.purchasePrice,
                salePrice: pStock.unitPrice,
                wholesalePrice: pStock.wholesalePrice,
                dealerPrice: pStock.dealerPrice,
                discount: _isPercentDiscount
                    ? pStock.discountInPercent
                    : pStock.discount,
                discountType: pStock.discountType,
              ),
            );

            productQtyController.text = variationList
                .fold<num>(0, (p, eV) => p + (eV?.quantity ?? 0))
                .addCommaSeparator;
            freeQtyController.text = variationList
                .fold<num>(0, (p, eV) => p + (eV?.freeQuantity ?? 0))
                .addCommaSeparator;
          },
        );
      }
    }

    // Assign Dropdown's data
    await categoryRepo.getCategoryList().then(
          (value) => selectedCategory(_data.productCategoryId),
        );
    await brandRepo.getBrandList().then(
          (value) => selectedBrand(_data.brandId),
        );
    await brandModelRepo.getProductBrandModelList().then(
          (value) => selectedBrandModel(_data.pModelId),
        );
    await productWarrantyRepo.getWarrantyList().then(
          (value) => selectedWarranty(_data.warrantyId),
        );
    await unitRepo.getUnitList().then(
          (value) => selectedUnit(_data.unitId),
        );
  }
  //-------------Product Editing Functions-------------//

  //-------------Form Fields Props-------------//
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  late final TextEditingController productNameController =
      TextEditingController();

  late final TextEditingController articleCodeController =
      TextEditingController();

  // Product Stock Info
  late final TextEditingController productQtyController =
      TextEditingController();
  late final TextEditingController freeQtyController = TextEditingController();
  late final TextEditingController lowStockController = TextEditingController();

  late final TextEditingController manufactureController =
      TextEditingController();
  late final TextEditingController expireDateController =
      TextEditingController();
  late final TextEditingController manufacturingDateController =
      TextEditingController();
  late final TextEditingController descriptionController =
      TextEditingController();
  // Product Stock Info

  // Product Pricing Info
  late final TextEditingController purchasePriceController =
      TextEditingController();
  late final TextEditingController salesPriceController =
      TextEditingController();
  late final TextEditingController discountController = TextEditingController();
  late final TextEditingController dealerPriceController =
      TextEditingController();
  late final TextEditingController wholeSalePriceController =
      TextEditingController();
  // Product Pricing Info

  //------Selected Options-------//
  // Basic Info
  Rx<num?> selectedCategory = Rx<num?>(null);
  Rx<productsModel.ProductType?> selectedProductType =
      Rx<productsModel.ProductType?>(productsModel.ProductType.Standard);
  Rx<num?> selectedBrand = Rx<num?>(null);
  Rx<num?> selectedBrandModel = Rx<num?>(null);
  Rx<num?> selectedWarranty = Rx<num?>(null);

  List<brandModel.BrandModel> getBrandModelList(num? brandID) {
    if (brandID == null) return [];

    var _tempList = brandModelRepo.productBrandModels
        .where((element) => element.brandId == brandID)
        .toList();

    return _tempList;
  }
  // Basic Info

  // Stock Info
  Rx<num?> selectedUnit = Rx<num?>(null);
  Rx<num?> selectedWarehouse = Rx<num?>(null);
  List<String> serialNumbers = <String>[];
  List<String> freeSerialNumbers = <String>[];
  RxList<productsModel.CustomVariation?> variationList =
      RxList(<productsModel.CustomVariation?>[]);
  // Stock Info

  // Pricing Info
  Rx<String?> selectedPurchasePrice = Rx<String?>(null);
  Rx<String?> selectedSalesPrice = Rx<String?>(null);
  Rx<String?> selectedDiscountType = Rx<String?>('Percentage');
  Rx<String?> selectedWholesalePrice = Rx<String?>(null);
  // Pricing Info

  //------Selected Options-------//
  //-------------Form Fields Props-------------//

  //Drawer Settings
  Map<String, Map<String, bool>> drawerSettings = {};

  //-------------Add Product Function--------------//
  void handleAddProduct({Widget? loadingWidget}) => Get.showOverlay(
        asyncFunction: () async {
          Map<String, dynamic>? result = await productRepo.addProduct(
            productName: productNameController.text,
            productCategoryID: selectedCategory.value!.toString(),
            skuCode: articleCodeController.text,
            productType: selectedProductType.value,
            brandID: selectedBrand.value?.toString(),
            pModelID: selectedBrandModel.value?.toString(),
            warrantyID: selectedWarranty.value?.toString(),
            images: productImages,
            // Stock Info
            quantity: productQtyController.text.removeComma,
            serialNo: serialNumbers.isNotEmpty ? serialNumbers : null,
            freeSerialNo:
                freeSerialNumbers.isNotEmpty ? freeSerialNumbers : null,
            freeQuantity: freeQtyController.text.removeComma,
            unitID: selectedUnit.value?.toString(),
            warehouseID: selectedWarehouse.value?.toString(),
            lowQuantity: lowStockController.text.removeComma,
            expireDate: expireDateController.text,
            manufacturer: manufactureController.text,
            manufacturingDate: manufacturingDateController.text,
            description: descriptionController.text,
            // Stock Info

            // Pricing Info
            purchasePrice: purchasePriceController.text.removeComma,
            salePrice: salesPriceController.text.removeComma,
            discountType: selectedDiscountType.value,
            discount: discountController.text.isNotEmpty
                ? discountController.text.removeComma
                : "0",
            dealerPrice: dealerPriceController.text.removeComma,
            wholesalePrice: wholeSalePriceController.text.removeComma,
            // Pricing Info

            variations: variationList,
          );

          if (result != null) {
            if (result['statusCode'] != 201) {
              showScaffoldToast(
                context: Get.context!,
                message: result['message']!['message'],
              );
            } else {
              await productRepo.updateProductList().then(
                    (value) => _updateDependency(),
                  );
              Get.back(closeOverlays: true, result: true);
            }
          }
        },
        loadingWidget: loadingWidget,
      );
  //-------------Add Product Function--------------//

  //-------------Edit Product Function--------------//
  void handleEditing({Widget? loadingWidget}) => Get.showOverlay(
        asyncFunction: () async {
          Map<String, dynamic>? result = await productRepo.editProduct(
            productID: editProductValue!.id!,
            productName: productNameController.text,
            productCategoryID: selectedCategory.value!.toString(),
            skuCode: articleCodeController.text,
            productType: selectedProductType.value,
            brandID: selectedBrand.value?.toString(),
            pModelID: selectedBrandModel.value?.toString(),
            warrantyID: selectedWarranty.value?.toString(),
            oldImages: oldImages,
            images: productImages,

            // Stock Info
            quantity: productQtyController.text.removeComma,
            serialNo: serialNumbers.isNotEmpty ? serialNumbers : null,
            freeSerialNo:
                freeSerialNumbers.isNotEmpty ? freeSerialNumbers : null,
            freeQuantity: freeQtyController.text.removeComma,
            unitID: selectedUnit.value?.toString(),
            warehouseID: selectedWarehouse.value?.toString(),
            lowQuantity: lowStockController.text.removeComma,
            expireDate: expireDateController.text,
            manufacturer: manufactureController.text,
            manufacturingDate: manufacturingDateController.text,
            description: descriptionController.text,
            // Stock Info

            // Pricing Info
            purchasePrice: purchasePriceController.text.removeComma,
            salePrice: salesPriceController.text.removeComma,
            discountType: selectedDiscountType.value,
            discount: discountController.text.isNotEmpty
                ? discountController.text.removeComma
                : "0",
            dealerPrice: dealerPriceController.text.removeComma,
            wholesalePrice: wholeSalePriceController.text.removeComma,
            // Pricing Info

            variations: variationList,
          );

          if (result != null) {
            if (result['statusCode'] != 200) {
              showScaffoldToast(
                context: Get.context!,
                message:
                    result['message']?['message'] ?? 'Unknown Error Occured',
              );
            } else {
              await productRepo.updateProductList().then(
                    (value) => _updateDependency(),
                  );
              var _decodedData = result['message']?['data'];

              productsModel.Product? _product =
                  productsModel.Product.fromJson(_decodedData);
              Get.back(closeOverlays: true, result: _product);
            }
          }
        },
        loadingWidget: loadingWidget,
      );
  //-------------Edit Product Function--------------//

  //-------Update Dependency--------//
  ProductListController? _productListController;
  void _findDepency() {
    if (Get.isRegistered<ProductListController>()) {
      _productListController = Get.find<ProductListController>();
    } else {
      _productListController =
          Get.put<ProductListController>(ProductListController());
    }
  }

  void _updateDependency() {
    _findDepency();
    if (_productListController != null) {
      _productListController!.handleSearch();
    }
  }
  //-------Update Dependency--------//

  @override
  void onInit() async {
    isEditMode = Get.arguments['isEditMode'] ?? false;
    checkIfEditMode(isEditMode).then((value) => update());

    businessSettings.cloudSettings?.product?.toJson().forEach((key, value) {
      Map<String, Map<String, bool>> _temp = {};
      _temp[key] = {};
      value.forEach((innerKey, innerValue) {
        if (innerValue is bool) {
          _temp[key]![innerKey] = innerValue;
        }
      });
      drawerSettings.addAll(_temp);
    });

    await fetchRepoData().then((value) => update());

    super.onInit();
  }
}
