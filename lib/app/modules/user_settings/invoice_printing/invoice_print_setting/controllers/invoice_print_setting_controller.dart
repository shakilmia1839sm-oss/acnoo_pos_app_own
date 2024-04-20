import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:invoice_generator/invoice_generator.dart';

import '../../../../../../services/api_services/api_const.dart';
import '../../../../../data/business/business_settings/business_settings_repo.dart';
import '../../../../../data/business/due_list/due_invoice_model.dart';
import '../../../../../data/user_info/user_info_model.dart';
import '../../../../../data/business/sales/sale/sales_list_model.dart';
import '../../../../../data/invoice_print_model.dart' as settings;
import '../../../../../data/products/purchase/purchase_list_model.dart';
import '../../../../../data/user_info/user_info_repo.dart';

import '../../../../../../core/invoice_model_handler/invoice_model_handler.dart'
    as imh;
import '../../../../../widgets/helper_widgets/loading_widget.dart';

class InvoicePrintSettingController extends GetxController {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  String qrString = '';
  String _generateQRString(UserInfo? user) {
    if (user == null) return '';
    var _tempString =
        'Shop Name : ${user.business?.name ?? ''}\nPhone : ${user.phone ?? ''}\nEmail : ${user.email ?? ''}';
    return _tempString;
  }

  //--------------API Repos--------------//
  final apiConf = AcnooAppApi();
  final userInfo = UserInfoRepoSingleton.instance.userInfo;
  var invoiceSettings = settings.InvoicePrintModel();
  //--------------API Repos--------------//

  //-----------Providers----------//

  //Drawer Settings
  Map<String, Map<String, dynamic>> drawerSettings = {};
  final businessSettings = Get.find<BusinessSettingsRepository>();

  Future<void> handleSavingSettings({
    required bool isOpened,
    Function(String error)? onError,
  }) async {
    if (!isOpened) {
      try {
        String? _savedSettings = await businessSettings.updateBusinessSettings(
          settingsType: ABSettingsType.INVOICE,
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

  bool fromTransaction = true;
  SaleData? saleInvoice;
  PurchaseData? purchaseInvoice;
  DueInvoice? dueInvoice;
  AcnooInvoiceType invoiceType = AcnooInvoiceType.SALE;

  String? pdfPath;
  void _getData(bool fromTransaction) {
    if (!fromTransaction) return;

    var _data = Get.arguments?['invoiceData'];

    if (_data != null) {
      pdfPath = Get.arguments?['pdfPath'];
      if (_data is SaleData) {
        saleInvoice = _data;
        invoiceType = AcnooInvoiceType.SALE;
      } else if (_data is PurchaseData) {
        purchaseInvoice = _data;
        invoiceType = AcnooInvoiceType.PURCHASE;
      } else if (_data is DueInvoice) {
        dueInvoice = _data;
        invoiceType = AcnooInvoiceType.DUE;
      } else {
        return;
      }
    }
  }

  isPurchase() {
    var _data = Get.arguments?['invoiceData'];
    if (_data != null) {
      if (_data is SaleData) {
        return false;
      } else if (_data is PurchaseData) {
        return true;
      } else {
        return;
      }
    }
  }

  Future<String?> handleGeneratingInvoice() async {
    // bool _hasStoragePermission = await aph.getStoragePermission(Get.context!);
    // if (!_hasStoragePermission) return null;

    if (saleInvoice == null && purchaseInvoice == null && dueInvoice == null) {
      return null;
    }

    String? _path;
    await Get.showOverlay(
      asyncFunction: () async {
        _path = invoiceType == AcnooInvoiceType.DUE
            ? await InvoicePDFGenerator.generateReceiptPDF(
                receiptPDFModel: imh.convertToReceiptModel(
                  userInfo!,
                  dueInvoice: dueInvoice,
                ),
                settingsModel: businessSettings.invoicePrintSettingsModel(),
              )
            : await InvoicePDFGenerator.generateInvoicePDF(
                invoiceModel: invoiceType == AcnooInvoiceType.SALE
                    ? imh.convertToInvoiceModel(
                        userInfo!,
                        saleData: saleInvoice,
                      )
                    : imh.convertToInvoiceModel(
                        userInfo!,
                        purchaseData: purchaseInvoice,
                      ),
                settingsModel: businessSettings.invoicePrintSettingsModel(),
              );
      },
      loadingWidget: AcnooLoadingWidget(),
    );

    return _path;
  }

  final List<String> normalPrinterPaperSize = ["A4", "A5"];
  final List<String> normalPrinterTextSize = ["Small", "Medium", "Large"];
  final List<String> thermalPrinterPaperSize = ["2 Inch", "2.5 Inch"];

  @override
  void onInit() {
    fromTransaction = Get.arguments?['fromTransaction'] ?? true;
    businessSettings.cloudSettings?.invoicePrintSettings
        ?.toJson()
        .forEach((key, value) {
      if (value is Map<String, dynamic>) {
        drawerSettings[key] = Map<String, dynamic>.from(value);
      }
    });

    _getData(fromTransaction);
    qrString = _generateQRString(userInfo);
    super.onInit();
  }
}

enum AcnooInvoiceType { SALE, PURCHASE, DUE }
