import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../invoice_print_setting/views/invoice_print_setting_view.dart';
import '../controllers/print_invoice_controller.dart';

class PrintInvoiceView extends StatelessWidget {
  const PrintInvoiceView({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder<PrintInvoiceController>(
      builder: (controller) {
        return Scaffold(
          appBar: AppBar(
            title: Text(
              controller.printType == PrintType.A4
                  ? 'Print Preview'
                  : 'Pos Print Preview',
            ),
          ),
          bottomNavigationBar: Container(
            color: AcnooAppColors.kWhite,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: TextButton(
              onPressed: () {},
              style: AcnooButtonStyle.kPrimaryTextButton,
              child: Text('Print'),
            ),
          ),
          body: AcnooScaffoldContainer(
            child: controller.printType != PrintType.A4
                ? AcnooThermalPrintPreview(
                    controller: controller.printSettingController,
                  )
                : AcnooA4PrintPreview(
                    controller: controller.printSettingController,
                  ),
          ),
        );
      },
    );
  }
}
