import 'dart:io';

import 'package:electronics_pos/app/data/products/category/categories_repo.dart';
import 'package:electronics_pos/app/data/products/products/products_repo.dart';
import 'package:electronics_pos/app/data/products/warehouse/warehouse_repo.dart';
import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:intl/intl.dart';

import '../../../../../data/products/brands/brands_repo.dart';
import '../../../../../data/products/units/units_repo.dart';
import '../../../../../shared_controller/image_picker_controller.dart';

class AddNewProductController extends GetxController
    with GetTickerProviderStateMixin {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  //----------API Data Repo---------//
  final productRepo = ProductRepoSingleton.instance;
  final categoryRepo = ProductCategoriesRepoSingleton.instance;
  final brandRepo = BrandRepositorySingleton.instance;
  final unitRepo = UnitRepositorySingleton.instance;
  final warehouseRepo = WarehouseRepoSingleton.instance;

  //Fetch Data From Repo
  RxBool isLoading = false.obs;
  Future<void> fetchRepoData() async {
    isLoading(true);
    bool isComplete = await categoryRepo.getCategoryList() &&
        await brandRepo.getBrandList() &&
        await unitRepo.getUnitList() &&
        await warehouseRepo.getWarehouseList();
    isComplete ? isLoading(false) : isLoading(true);
    update();
  }

  //Stock & Pricing Tab Controller
  late TabController tabController;

  //----------Product Image Picker----------//
  final imagePickerController = Get.put(AcnooImagePickerController());
  RxList<File?> productImages = <File?>[].obs;

  Future<void> addProductImage(bool isCamera) async {
    if (isCamera) {
      final File? image = await imagePickerController.cameraImage();
      if (image != null) {
        productImages.add(image);
      }
    } else {
      final List<File?>? images =
          await imagePickerController.pickMultipleImages();
      if (images != null && images.isNotEmpty) {
        productImages.addAll(images);
      }
    }
    update();
  }

  //Drawer Settings
  Map<String, Map<String, RxBool>> drawerSettings = {
    'Items Section': {
      "Item Category": true.obs,
      "Description": false.obs,
      "Brand": true.obs,
      "Barcode scanning for items": true.obs,
    },
    'Items Stock': {
      "Quantity": true.obs,
      "Free Items Qty": true.obs,
      "Product Units": true.obs,
      "Warehouse": true.obs,
      "Low Stock QTY": true.obs,
      "Expire Date": true.obs,
      "Manufacture": true.obs,
    },
    'Items Variation': {
      "Size": true.obs,
      "Color": true.obs,
      "Weight": true.obs,
      "Capacity": false.obs,
      "Type": false.obs,
      "Warranty": false.obs,
      "Model": false.obs,
      "Low Stock": false.obs,
      "Expire Date": false.obs,
    },
    'Items Price': {
      "Sale Price": true.obs,
      "Discount Sales Price": true.obs,
      "Purchase Price": true.obs,
      "Dealer Price": true.obs,
      "Wholesale Price": true.obs,
    },
    'Taxes & Discount': {
      "Sale Price Tax": true.obs,
      "Purchase Price Tax": true.obs,
      "Dealer Price Tax": true.obs,
      "Wholesale Price Tax": true.obs,
      "Tax Rate": true.obs,
    },
  };
  List<String> barcodeScannerType = [
    "USB Scanner",
    "Phone camera",
  ];
  RxString selectedBarcodeScannerType = ''.obs;
  List<String> warrantyDuration = [
    "7 Days",
    "1  Month",
    "3 Month",
    "6 Month",
    "1 Year",
    "3 Years",
    "5 Years",
  ];

  //----------Form Field Controllers------------//
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final TextEditingController productNameController = TextEditingController();
  final TextEditingController articleCodeController = TextEditingController();
  final TextEditingController modelNameController = TextEditingController();
  final TextEditingController productWeightController = TextEditingController();
  final TextEditingController productSizeController = TextEditingController();
  final TextEditingController productColorController = TextEditingController();
  final TextEditingController productCapacityController =
      TextEditingController();
  final TextEditingController productTypeController = TextEditingController();
  final TextEditingController productQtyController = TextEditingController();
  final TextEditingController freeQtyController = TextEditingController();
  final TextEditingController lowStockController = TextEditingController();
  final TextEditingController serialNumberController = TextEditingController();
  final TextEditingController expireDateController = TextEditingController();
  final TextEditingController manufactureController = TextEditingController();
  final TextEditingController capacityController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController purchasePriceController = TextEditingController();
  final TextEditingController salesPriceController = TextEditingController();
  final TextEditingController discountSalesPriceController =
      TextEditingController();
  final TextEditingController dealerPriceController = TextEditingController();
  final TextEditingController wholeSalePriceController =
      TextEditingController();

  //-----------Selected Options-----------//
  int? selectedCategory;
  int? selectedBrand;
  int? selectedUnit;
  int? selectedWarehouse;
  String? selectedWarranty;
  RxList<String> serialNumbers = <String>[].obs;
  bool handleAddSerialNumber(String value) {
    if (value.isNotEmpty) {
      if (serialNumbers.length <= 50) {
        if (!serialNumbers.contains(value)) {
          serialNumbers.add(value);
          return true;
        }
      }
    }
    serialNumbers.refresh();
    return false;
  }

  Future<void> handleAddProduct({Widget? loadingWidget}) async {
    bool hasConnection = await InternetConnectionChecker().hasConnection;
    if (hasConnection) {
      await Get.showOverlay(
        asyncFunction: () async {
          Map<String, dynamic>? result = await productRepo.addProduct(
            product_category_id: selectedCategory ?? 0,
            brand_id: selectedBrand ?? 0,
            p_model_id: 1,
            unit_id: selectedUnit ?? 0,
            warehouse_id: selectedWarehouse ?? 0,
            name: productNameController.text,
            serial_no: serialNumbers,
            sku_code: articleCodeController.text,
            quantity: int.parse(productQtyController.text),
            low_quantity: int.parse(
              lowStockController.text.isEmpty ? '0' : lowStockController.text,
            ),
            purchase_price: double.parse(purchasePriceController.text),
            sale_price: double.parse(salesPriceController.text),
            dealer_price: double.parse(dealerPriceController.text),
            wholesale_price: double.parse(wholeSalePriceController.text.isEmpty
                ? '0'
                : wholeSalePriceController.text),
            date: DateFormat("dd/MM/yyyy").format(DateTime.now()),
            discount_type: 'Fixed',
            discount: double.parse(discountSalesPriceController.text),
            warranty: selectedWarranty ?? '',
            manufacturer: manufactureController.text,
            capacity: capacityController.text,
            // ignore: invalid_use_of_protected_member
            images: productImages.value,
          );

          if (result != null) {
            if (result['statusCode'] != 201) {
              showScaffoldToast(
                context: Get.context!,
                message: result['message']['message'],
              );
            } else {
              await productRepo.updateProductList().then(
                    (value) => Get.back(),
                  );
            }
          }
        },
        loadingWidget: loadingWidget,
      );
    } else {
      showScaffoldToast(
        context: Get.context!,
        message: 'No internet connection!',
      );
    }
  }

  @override
  void onInit() async {
    tabController = TabController(length: 2, vsync: this);
    tabController.addListener(() => update());
    selectedBarcodeScannerType.value = barcodeScannerType.first;

    await fetchRepoData();

    super.onInit();
  }
}

class AddNewProductValidator {}
