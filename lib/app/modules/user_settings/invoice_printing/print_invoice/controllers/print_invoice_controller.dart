import 'package:get/get.dart';

import '../../invoice_print_setting/controllers/invoice_print_setting_controller.dart';

class PrintInvoiceController extends GetxController {
  late InvoicePrintSettingController printSettingController;

  void _dependencyInjection() {
    try {
      printSettingController = Get.find<InvoicePrintSettingController>();
    } catch (e) {
      print(e);
      printSettingController = Get.put<InvoicePrintSettingController>(
        InvoicePrintSettingController(),
      );
    }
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
    _dependencyInjection();
    printType = _getPrintType();
    super.onInit();
  }
}

enum PrintType { A4, Thermal }
