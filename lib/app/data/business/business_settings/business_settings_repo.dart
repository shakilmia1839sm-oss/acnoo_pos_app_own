import 'dart:convert';

import 'package:dio/dio.dart' as dio;
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:invoice_generator/invoice_generator.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../../../../core/exceptions/network_exeception.dart';
import '../../../../services/api_services/api_const.dart';
import '../../../../services/storage_service/local_storage_service.dart';
import '../../../widgets/constants.dart';
import 'business_currency_model.dart' as cur;
import 'business_settings_model.dart' as bsm;

part 'business_settings_title_dict.dart';

class BusinessSettingsRepository extends GetxService {
  //----------------------Dependencies----------------------//
  final _box = Get.find<AcnooLocalStorageService>();
  final _storageKeys = AcnooLocalStorageKeys();
  final _apiConf = AcnooAppApi();
  //----------------------Dependencies----------------------//

  Future<BusinessSettingsRepository> init() async {
    _dioClient = dio.Dio(
      dio.BaseOptions(
        sendTimeout: Duration(seconds: 20),
        connectTimeout: Duration(seconds: 20),
        receiveTimeout: Duration(seconds: 20),
        baseUrl: AcnooAppApi().baseUrl,
      ),
    )..interceptors.add(
        PrettyDioLogger(
          requestHeader: true,
          requestBody: true,
          responseBody: true,
          compact: true,
        ),
      );

    return this;
  }

  //-----------Request Header-------------//
  late String _token;
  set token(String value) => _token = value;

  Map<String, String?> _getHeaders({String? token}) {
    Map<String, String?> headers = {
      'Accept': 'application/json',
    };

    if (token != null) {
      headers['Authorization'] = 'Bearer $token';
    }

    return headers;
  }
  //-----------Request Header-------------//

  //----------Http Client----------//
  late dio.Dio _dioClient;
  //----------Http Client---------//

  bsm.BaseSettings? cloudSettings;
  late final titleDict = AcnooSettingsDict();

  //-----------Get Settings-------------//
  Future<void> getBusinessSettings({
    bool reloadSettings = false,
  }) async {
    try {
      final response = await _dioClient.get(
        _apiConf.businessSettings,
        options: dio.Options(
          headers: _getHeaders(token: _token),
        ),
      );

      final _model = response.statusCode == 200
          ? bsm.BusinessSettingsModel.fromJson(response.data)
          : await _getModelFromLocal();

      cloudSettings = reloadSettings
          ? _model.data?.baseSettings
          : cloudSettings ?? _model.data?.baseSettings;

      await fetchCurrency().then(
        (cList) {
          final _bCurrency =
              cloudSettings?.product?.application?.toJson()['currency_id'];
          if (_bCurrency != null && _bCurrency is String?) {
            final _rCur = cList?.firstWhereOrNull(
              (nCur) => nCur.id.toString() == _bCurrency,
            );
            _box.writeData<String?>(
              _storageKeys.businessCurrency,
              jsonEncode(_rCur?.toJson()),
            );
          }
        },
      );
    } on dio.DioException catch (e) {
      print(e);
    }
  }

  Future<bsm.BusinessSettingsModel> _getModelFromLocal() async {
    var _localJSON = await rootBundle.loadString(
      'assets/json/business_settings.json',
    );
    return bsm.BusinessSettingsModel.fromJson(jsonDecode(_localJSON));
  }
  //-----------Get Settings-------------//

  //-----------Update Settings-------------//
  Future<String?> updateBusinessSettings({
    required ABSettingsType settingsType,
    required Map<String, Map<String, dynamic>> settings,
  }) async {
    Map<String, Map<String, Map<String, dynamic>>> _newSettings = {};
    switch (settingsType) {
      case ABSettingsType.PRODUCT:
        _newSettings[ABSettingsType.PRODUCT.postPrefix] = settings;
        break;
      case ABSettingsType.SALE:
        _newSettings[ABSettingsType.SALE.postPrefix] = settings;
        break;
      case ABSettingsType.PURCHASE:
        _newSettings[ABSettingsType.PURCHASE.postPrefix] = settings;
        break;
      case ABSettingsType.PARTY:
        _newSettings[ABSettingsType.PARTY.postPrefix] = settings;
        break;
      case ABSettingsType.INVOICE:
        _newSettings[ABSettingsType.INVOICE.postPrefix] = settings;
        break;
      case ABSettingsType.SMS:
        _newSettings[ABSettingsType.SMS.postPrefix] = settings;
        break;
      case ABSettingsType.ONLINE_STORE:
        _newSettings[ABSettingsType.ONLINE_STORE.postPrefix] = settings;
        break;
      default:
    }

    try {
      dio.Response _response = await _dioClient
          .post(
        _apiConf.businessSettings,
        options: dio.Options(
          headers: _getHeaders(token: _token),
        ),
        data: _newSettings,
      )
          .timeout(
        const Duration(seconds: 20),
        onTimeout: () {
          final _reason = CustomTimeoutException(
            requestOptions: dio.RequestOptions(),
          );
          throw _reason;
        },
      );
      if (_response.statusCode == 200) {
        await getBusinessSettings(reloadSettings: true);
        return null;
      }
      return 'Something went wrong, please try again';
    } on dio.DioException catch (e) {
      String? _errorMessage;
      switch (e.type) {
        case dio.DioExceptionType.sendTimeout ||
              dio.DioExceptionType.receiveTimeout ||
              dio.DioExceptionType.connectionTimeout:
          _errorMessage = 'Could not save settings, please try again';
          break;

        case dio.DioExceptionType.unknown:
          _errorMessage = 'Could not save settings, please try again';
          break;
        default:
      }

      return _errorMessage;
    }
  }

  Future<String?> updateSingleBusinessSettings({
    required ABSettingsType settingsType,
    required Map<String, dynamic> settings,
  }) async {
    Map<String, Map<String, dynamic>> _newSettings = {};
    switch (settingsType) {
      case ABSettingsType.PREFIX:
        _newSettings[ABSettingsType.PREFIX.postPrefix] = settings;
        break;

      default:
    }

    try {
      dio.Response _response = await _dioClient
          .post(
        _apiConf.businessSettings,
        options: dio.Options(
          headers: _getHeaders(token: _token),
        ),
        data: _newSettings,
      )
          .timeout(Duration(seconds: 20), onTimeout: () {
        throw CustomTimeoutException(requestOptions: dio.RequestOptions());
      });
      if (_response.statusCode == 200) {
        await getBusinessSettings(reloadSettings: true);
        return null;
      }
      return 'Something went wrong, please try again';
    } on dio.DioException catch (e) {
      String? _errorMessage;
      switch (e.type) {
        case dio.DioExceptionType.sendTimeout ||
              dio.DioExceptionType.receiveTimeout ||
              dio.DioExceptionType.connectionTimeout:
          _errorMessage = 'Could not save settings, please try again';
          break;

        case dio.DioExceptionType.unknown:
          _errorMessage = 'Could not save settings, please try again';
          break;
        default:
      }

      return _errorMessage;
    }
  }
  //-----------Update Settings-------------//

  InvoicePrintSettingsModel invoicePrintSettingsModel({
    bool showInvoiceCurrentDue = true,
    bool showInvoiceDiscount = true,
    bool? showItemDiscount,
    bool showInvoicePreviousDue = true,
    bool showInvoiceServiceCharge = true,
    bool showInvoiceVat = true,
  }) {
    return InvoicePrintSettingsModel(
      companyInfo: PrintCompanyInfo(
        showLogo:
            cloudSettings?.invoicePrintSettings?.companyInfo?.logo ?? false,
        showAddress:
            cloudSettings?.invoicePrintSettings?.companyInfo?.address ?? false,
        showEmail:
            cloudSettings?.invoicePrintSettings?.companyInfo?.email ?? false,
        showMobile:
            cloudSettings?.invoicePrintSettings?.companyInfo?.mobile ?? false,
        currency: AcnooUtils.businessCurrency,
      ),
      printerSettings: PrinterSettings(
        normalPrinter: NormalPrinter(
            paperSize: cloudSettings?.invoicePrintSettings?.printerSettings
                    ?.normalPrinter?.paperSize ??
                'A4',
            printFooterSettings: PrintFooterSettings(
              showCustomMessage: cloudSettings?.invoicePrintSettings
                      ?.printFooterSettings?.showCustomMessage ??
                  false,
              showMessageTitle: cloudSettings?.invoicePrintSettings
                      ?.printFooterSettings?.showMessageTitle ??
                  false,
              customMessagePDFModel: CustomMessagePDFModel(
                messageTitle: cloudSettings
                    ?.invoicePrintSettings?.printFooterSettings?.messageTitle,
                customMessage: cloudSettings
                    ?.invoicePrintSettings?.printFooterSettings?.messageBody,
              ),
            ),
            textSize: switch (cloudSettings?.invoicePrintSettings
                ?.printerSettings?.normalPrinter?.textSize) {
              "SMALL" => PDFTextSizes.SMALL,
              "MEDIUM" => PDFTextSizes.MEDIUM,
              "LARGE" => PDFTextSizes.LARGE,
              _ => PDFTextSizes.MEDIUM,
            }),
        thermalPrinter: ThermalPrinter(
          paperSize: cloudSettings?.invoicePrintSettings?.printerSettings
                  ?.thermalPrinter?.paperSize ??
              '2 INCH',
        ),
      ),
      invoiceItem: PrintInvoiceItem(
        showItemDiscount:
            (cloudSettings?.invoicePrintSettings?.invoiceItem?.discount ??
                    false) &&
                (showItemDiscount ?? false),
        showItemWarranty:
            cloudSettings?.invoicePrintSettings?.invoiceItem?.warranty ?? false,
        showInvoiceCurrentDue: showInvoiceCurrentDue,
        showInvoiceDiscount: showInvoiceDiscount,
        showInvoicePreviousDue: showInvoicePreviousDue,
        showInvoiceServiceCharge: showInvoiceServiceCharge,
        showInvoiceVat: showInvoiceVat,
      ),
      action: PrintAction(
        invoiceShare:
            cloudSettings?.invoicePrintSettings?.action?.share ?? false,
        normalPrint:
            cloudSettings?.invoicePrintSettings?.action?.print ?? false,
        thermalPrinter:
            cloudSettings?.invoicePrintSettings?.action?.posPrint ?? false,
      ),
    );
  }

  //-----------Currency Settings-------------//
  Future<List<cur.Currencies>?> fetchCurrency() async {
    try {
      dio.Response _response = await _dioClient
          .get(
        _apiConf.baseUrl + _apiConf.currency,
        options: dio.Options(
          headers: _getHeaders(token: _token),
        ),
      )
          .timeout(
        const Duration(seconds: 20),
        onTimeout: () {
          throw CustomTimeoutException(requestOptions: dio.RequestOptions());
        },
      );
      ;

      if (_response.statusCode == 200) {
        cur.CurrencyModel _currencyModel =
            cur.CurrencyModel.fromJson(_response.data);

        return (_currencyModel.data?.currencies ?? [])
          ..insert(
            0,
            cur.Currencies(
              id: 0,
              name: 'No Currency',
              isoCode: 'No currency',
              symbol: '',
              defaults: 0,
              status: 0,
            ),
          );
      }
    } on dio.DioException catch (e) {
      print(e.message);
    }
    return null;
  }
  //-----------Currency Settings-------------//
}
