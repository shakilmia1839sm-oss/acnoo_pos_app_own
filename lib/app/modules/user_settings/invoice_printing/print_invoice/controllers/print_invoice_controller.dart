import 'package:get/get.dart';

import '../../invoice_print_setting/controllers/invoice_print_setting_controller.dart';

class PrintInvoiceController extends GetxController {
  late InvoicePrintSettingController printSettingController;
  InvoicePrintSettingController? _getController() {
    var _data = Get.arguments['controller'];
    if (_data == null && _data is! InvoicePrintSettingController) return null;
    return _data;
  }

  late PrintType printType;

  PrintType _getPrintType() {
    var _data = Get.arguments['print-type'];
    if (_data == null && _data is! String) return PrintType.A4;

    var _tempType = _data == 'A4' ? PrintType.A4 : PrintType.Thermal;

    return _tempType;
  }

  @override
  void onInit() {
    printSettingController = _getController() ??
        Get.put<InvoicePrintSettingController>(
          InvoicePrintSettingController(),
        );
    printType = _getPrintType();
    super.onInit();
  }
}

enum PrintType { A4, Thermal }
