import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:intl/intl.dart';
import 'package:invoice_generator/invoice_generator.dart';

import '../../../../../../services/storage_service/local_storage_service.dart';
import '../../../../../data/business/sales/sale/sales_list_model.dart';
import '../../../../../widgets/helper_widgets/loading_widget.dart';
import '../../../../../../services/api_services/api_const.dart';
import '../../../../../data/business/sales/sale/sales_repo.dart';
import '../../../../../data/invoice_print_model.dart' as settings;
import '../../../../../data/user_info/user_info_repo.dart';

import '../../../../../../services/permisson_handler/acnoo_permisson_handler.dart'
    as aph;

class SalesListController extends GetxController {
  final salesRepo = SalesRepoSingleton.instance;
  var invoiceSettings = settings.InvoicePrintModel();
  final userInfo = UserInfoRepoSingleton.instance.userInfo;
  final GetStorage _box = GetStorage();

  final _storageKeys = AcnooLocalStorageKeys();
  //------------Sales List Filter Properties------------//
  late final TextEditingController searchController = TextEditingController();
  String? fromDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
  String? toDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
  String? selectedFilter;
  //Filter By Frequency
  Map<String, dynamic> filters = <String, dynamic>{
    'All Sales': null,
    'Due Sales': 'Due',
    'Paid Sales': 'Paid',
    'Return Sales': 'Return',
    'Loan Sales': 'Loan',
  };
  //------------Sales List Filter Properties------------//

  //------------Sales List Pagination Properties------------//
  final PagingController<int, SaleData> pagingController =
      PagingController(firstPageKey: 1);

  bool _isLastPage = false;

  Future<List<SaleData>> getSalesList(int pageKey) async {
    SalesListModel? _data;
    try {
      final result = await salesRepo.searchSalesList(
        nextPage: pageKey.toString(),
        searchQuery: searchController.text,
        fromDate: fromDate,
        toDate: toDate,
        filter: selectedFilter,
      );

      if (result != null) {
        _data = result['data'] as SalesListModel;

        _isLastPage =
            _data.data?.sale?.lastPage == _data.data?.sale?.currentPage;
        return _data.data?.sale?.data ?? [];
      }
    } catch (error) {
      print('Error fetching sales list: $error');
    } finally {
      calculateOverview(_data);
    }
    return [];
  }

  Future<void> pagination({required int pageKey}) async {
    try {
      final newItems = await getSalesList(pageKey);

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
  //------------Sales List Pagination Properties------------//

  //Tab Title
  List<String> tabTitle = [
    "All Sales",
    "Due Sales",
    "Paid Sales",
    "Return Sales",
    "Loan Sales",
  ];

  Future<void> deleteSales(int salesID) async {
    await Get.showOverlay(
      asyncFunction: () async {
        try {
          await salesRepo.deleteSales(salesID);
          salesRepo.salesList?.data?.sale?.data!
              .removeWhere((sale) => sale.id == salesID);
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

  RxNum totalSale = RxNum(0);
  RxNum totalDue = RxNum(0);
  RxNum totalReturn = RxNum(0);
  void calculateOverview(SalesListModel? salesListModel) {
    totalSale(0);
    totalDue(0);
    totalReturn(0);
    if (salesListModel == null) return;
    totalSale(salesListModel.data?.saleFilterTotal?.first.saleTotal ?? 0);

    totalDue(salesListModel.data?.saleFilterTotal?.first.saleDue ?? 0);
    totalReturn(salesListModel.data?.saleReturnTotal);
  }

  @override
  void onInit() async {
    pagingController.addPageRequestListener(
      (pageKey) => pagination(pageKey: pageKey),
    );
    getInvoiceSettings();
    super.onInit();
  }

  Future<String?> handleGeneratingInvoice(SaleData saleData) async {
    bool _hasStoragePermission = await aph.getStoragePermission(Get.context!);
    if (!_hasStoragePermission) return null;

    String? _path;
    await Get.showOverlay(
      asyncFunction: () async {
        _path = await InvoicePDFGenerator().generateInvoicePDF(
          invoiceModel: SalePurcahsePDFModel(
            companyInfoPDFModel: CompanyInfoPDFModel(
              companyName: userInfo?.business?.name,
              companyMobile: userInfo?.phone,
              companyAddress: userInfo?.business?.businessAddress,
              companyEmail: userInfo?.email,
              companyLogoUrl:
                  (userInfo?.image != null || userInfo!.image!.isNotEmpty)
                      ? AcnooAppApi().imageBaseUrl + userInfo!.image!
                      : null,
            ),
            customMessagePDFModel: CustomMessagePDFModel(
              messageTitle: 'Warranty Void',
              customMessage:
                  'Any warranty voided should be returned within 14 days of purchase date.',
            ),
            invoiceHeaderPDFModel: InvoiceHeaderPDFModel(
              customerName: saleData.party?.name,
              customerMobile: saleData.party?.phone,
              customerAddress: saleData.party?.address,
              invoiceNo: saleData.invoice,
              date: DateTime.parse(saleData.saleDate ?? ''),
              billType: saleData.paymentTypeId,
              soldBy: userInfo?.name,
              saleBy: userInfo?.name,
            ),
            invoiceOverViewPDFModel: InvoiceOverViewPDFModel(
              items: saleData.saleDetails
                  ?.map((item) => InvoiceItemPDFModel(
                        itemName: item.product?.name,
                        quantity: item.quantity,
                        unitPrice: item.salePrice,
                        subtotalAmount: item.totalPrice,
                        discount: item.discount,
                        serialNo: item.serialNo,
                        warranty: item.warranty,
                      ))
                  .toList(),
              invoiceSubtotal: saleData.totalAmount,
              invoiceDiscount: saleData.discount,
              invoiceDiscountPercentage: saleData.discountPercent,
              invoiceVat: saleData.vatAmount,
              invoiceVatPercentage: saleData.vatPercent,
              invoiceServiceCharge: saleData.serviceCharge,
              invoiceGrandTotal: saleData.grandTotal,
              paidAmount: saleData.paidAmount,
              currentDueAmount: saleData.payableDueAmount,
            ),
          ),
          settingsModel: InvoicePrintSettingsModel(
            companyInfo: PrintCompanyInfo(),
            printerSettings: PrinterSettings(
              normalPrinter: NormalPrinter(
                paperSize: "A4",
                printFooterSettings: PrintFooterSettings(),
              ),
              thermalPrinter: ThermalPrinter(paperSize: "2 INCH"),
            ),
            invoiceItem: PrintInvoiceItem(),
            action: PrintAction(),
          ),
        );
      },
      loadingWidget: AcnooLoadingWidget(),
    );

    return _path;
  }

  //Drawer Settings
  Map<String, Map<String, RxBool>> drawerSettings = {
    'Print Company Info': {
      "Company Name": true.obs,
      "Mobile number": true.obs,
      "Email": true.obs,
      "Address": true.obs,
    },
    'Print Taxes': {
      "Total Item Quantity": true.obs,
      "VAT/GST": true.obs,
    },
    'Action': {
      "Print": true.obs,
      "Pos Print": true.obs,
      "Share": true.obs,
    },
  };

  void getInvoiceSettings() {
    if (_box.read(_storageKeys.invoiceSettings) != null) {
      invoiceSettings = settings.InvoicePrintModel.fromJson(
          jsonDecode(_box.read(_storageKeys.invoiceSettings)));
    } else {
      var data = settings.InvoicePrintModel(
          action: settings.Action(
            print: drawerSettings['Action']!['Print']!.value,
            share: drawerSettings['Action']!['Pos Print']!.value,
            posPrint: drawerSettings['Action']!['Share']!.value,
          ),
          printCompanyInfo: settings.PrintCompanyInfo(
            companyName:
                drawerSettings['Print Company Info']!['Company Name']!.value,
            mobilenumber:
                drawerSettings['Print Company Info']!['Mobile number']!.value,
            address: drawerSettings['Print Company Info']!['Email']!.value,
            email: drawerSettings['Print Company Info']!['Address']!.value,
          ),
          printTaxes: settings.PrintTaxes(
            totalItemQuantity:
                drawerSettings['Print Taxes']!['Total Item Quantity']!.value,
            vatgst: drawerSettings['Print Taxes']!['VAT/GST']!.value,
          ));
      print(jsonEncode(data.toJson()));
      var settingsData = jsonEncode(data.toJson()).toString();
      invoiceSettings =
          settings.InvoicePrintModel.fromJson(jsonDecode(settingsData));
    }
  }
}
