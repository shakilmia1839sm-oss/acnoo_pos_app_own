import 'dart:io';

import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:invoice_generator/invoice_generator.dart';
import 'package:pdf/pdf.dart';
import 'package:printing/printing.dart';

import '../../../../../../core/invoice_model_handler/invoice_model_handler.dart'
    as imh;
import '../../../../../../services/api_services/api_const.dart';
import '../../../../../../services/language/lang_keys.dart';
import '../../../../../data/business/business_settings/business_settings_repo.dart';
import '../../../../../data/business/due_list/due_invoice_model.dart';
import '../../../../../data/business/sales/sale/return_sales_model.dart' as rsm;
import '../../../../../data/business/sales/sale/sales_list_model.dart';
import '../../../../../data/invoice_print_model.dart' as settings;
import '../../../../../data/products/purchase/purchase_list_model.dart';
import '../../../../../data/products/purchase/purchase_return_list_model.dart'
    as prlm;
import '../../../../../data/products/warehouse/stock_transfer_list_model.dart'
    as stlm;
import '../../../../../data/user_info/user_info_model.dart';
import '../../../../../data/user_info/user_info_repo.dart';
import '../../../../../widgets/common_widgets.dart';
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
          LangKeys.anUnexpectedErrorOccurredWhileSavingSettings.tr,
        );
      }
    }
  }

  String? defaultPreview;
  //-----------Providers----------//

  bool fromTransaction = true;
  SaleData? saleInvoice;
  rsm.SaleReturnData? saleReturnInvoice;
  PurchaseData? purchaseInvoice;
  prlm.PurchaseReturn? purchaseReturnInvoice;
  DueInvoice? dueInvoice;
  List<DueInvoice?>? multiDueInvoice;
  stlm.StockTransfer? stockTransferInvoice;

  AcnooInvoiceType invoiceType = AcnooInvoiceType.SALE;

  String? pdfPath;

  Future<void> _getData(bool fromTransaction) async {
    isLoading(true);
    if (!fromTransaction) return;

    var _data = Get.arguments?['invoiceData'];

    if (_data != null) {
      if (_data is SaleData) {
        saleInvoice = _data;
        invoiceType = AcnooInvoiceType.SALE;
      } else if (_data is PurchaseData) {
        purchaseInvoice = _data;
        invoiceType = AcnooInvoiceType.PURCHASE;
      } else if (_data is DueInvoice) {
        dueInvoice = _data;
        invoiceType = AcnooInvoiceType.DUE;
      } else if (_data is List) {
        multiDueInvoice = _data as List<DueInvoice?>;
        invoiceType = AcnooInvoiceType.DUE;
      } else if (_data is rsm.SaleReturnData) {
        saleReturnInvoice = _data;
        invoiceType = AcnooInvoiceType.SALERETURN;
      } else if (_data is prlm.PurchaseReturn) {
        purchaseReturnInvoice = _data;
        invoiceType = AcnooInvoiceType.PURCHASERETURN;
      } else if (_data is stlm.StockTransfer) {
        stockTransferInvoice = _data;
        invoiceType = AcnooInvoiceType.STOCKTRANSFER;
      }
    }
  }

  RxBool isLoading = false.obs;

  Future<String?> handleGeneratingInvoice() async {
    if (saleInvoice == null &&
        saleReturnInvoice == null &&
        purchaseInvoice == null &&
        dueInvoice == null &&
        purchaseReturnInvoice == null &&
        multiDueInvoice == null &&
        stockTransferInvoice == null) {
      return null;
    }

    bool? _hasItemDiscount = false;
    if (saleInvoice != null) {
      _hasItemDiscount = saleInvoice?.saleDetails?.any(
        (_) => (_.discount ?? 0) > 0,
      );
    } else if (purchaseInvoice != null) {
      _hasItemDiscount = purchaseInvoice?.purchaseDetails?.any(
        (_) => (_.discount ?? 0) > 0,
      );
    }

    final _path = await Get.showOverlay(
      asyncFunction: () async {
        return invoiceType == AcnooInvoiceType.DUE
            ? await InvoicePDFGenerator.generateReceiptPDF(
                receiptPDFModel: imh.convertToReceiptModel(
                  userInfo!,
                  dueInvoice: multiDueInvoice,
                ),
                settingsModel: businessSettings.invoicePrintSettingsModel(),
              )
            : invoiceType == AcnooInvoiceType.STOCKTRANSFER
                ? await InvoicePDFGenerator.generateStockTransferInvoice(
                    invoiceModel: imh.convertTransferInvoiceModel(
                      userInfo!,
                      transferData: stockTransferInvoice,
                    ),
                    settingsModel: businessSettings.invoicePrintSettingsModel(),
                  )
                : await InvoicePDFGenerator.generateInvoicePDF(
                    invoiceModel: switch (invoiceType) {
                      AcnooInvoiceType.SALE => imh.convertToInvoiceModel(
                          userInfo!,
                          saleData: saleInvoice,
                        ),
                      AcnooInvoiceType.SALERETURN => imh.convertToInvoiceModel(
                          userInfo!,
                          saleReturn: saleReturnInvoice,
                        ),
                      AcnooInvoiceType.PURCHASE => imh.convertToInvoiceModel(
                          userInfo!,
                          purchaseData: purchaseInvoice,
                        ),
                      AcnooInvoiceType.PURCHASERETURN =>
                        imh.convertToInvoiceModel(
                          userInfo!,
                          purchaseReturn: purchaseReturnInvoice,
                        ),
                      _ => null,
                    },
                    settingsModel: businessSettings.invoicePrintSettingsModel(
                      showItemDiscount: _hasItemDiscount,
                    ),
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
    final _pdfPath = Get.arguments?['pdfPath'];

    businessSettings.cloudSettings?.invoicePrintSettings
        ?.toJson()
        .forEach((key, value) {
      if (value is Map<String, dynamic>) {
        drawerSettings[key] = Map<String, dynamic>.from(value);
      }
    });
    defaultPreview =
        drawerSettings['printer_settings']?['default_preview'] ?? 'A4';

    if (fromTransaction) {
      if (_pdfPath != null && _pdfPath is String && _pdfPath.isNotEmpty) {
        pdfPath = _pdfPath;
      } else {
        _getData(fromTransaction).then((_) async {
          if (defaultPreview == 'A4') {
            pdfPath = await handleGeneratingInvoice();
          }
        }).then((_) {
          isLoading(false);
          update();
        });
      }
    }
    qrString = _generateQRString(userInfo);
    super.onInit();
  }

  void getPDF() async {
    if (pdfPath == null) {
      try {
        final _newPath = await handleGeneratingInvoice();
        if (_newPath == null) {
          return showScaffoldToast(
            context: Get.context!,
            // message: "Unable to generate pdf! please try again.",
            message: LangKeys.unableToGeneratePdfPleaseTryAgain.tr,
          );
        } else {
          return _printPdf(_newPath);
        }
      } catch (e) {
        return showScaffoldToast(
          context: Get.context!,
          // message: "Unable to generate pdf! please try again.",
          message: LangKeys.unableToGeneratePdfPleaseTryAgain.tr,
        );
      }
    } else {
      return _printPdf(pdfPath!);
    }
  }

  Future<void> _printPdf(String filePath) async {
    final file = File(filePath);
    final bytes = await file.readAsBytes();
    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => bytes,
    );
  }

  getInvoiceData() {
    return switch (invoiceType) {
      AcnooInvoiceType.SALE => imh.convertToInvoiceModel(
          userInfo!,
          saleData: saleInvoice,
        ),
      AcnooInvoiceType.SALERETURN => imh.convertToInvoiceModel(
          userInfo!,
          saleReturn: saleReturnInvoice,
        ),
      AcnooInvoiceType.PURCHASE => imh.convertToInvoiceModel(
          userInfo!,
          purchaseData: purchaseInvoice,
        ),
      AcnooInvoiceType.PURCHASERETURN => imh.convertToInvoiceModel(
          userInfo!,
          purchaseReturn: purchaseReturnInvoice,
        ),
      AcnooInvoiceType.DUE => imh.convertToReceiptModel(
          userInfo!,
          dueInvoice: multiDueInvoice,
        ),
      AcnooInvoiceType.STOCKTRANSFER => imh.convertTransferInvoiceModel(
          userInfo!,
        )
    };
  }
}

enum AcnooInvoiceType {
  SALE,
  PURCHASE,
  DUE,
  SALERETURN,
  PURCHASERETURN,
  STOCKTRANSFER
}
