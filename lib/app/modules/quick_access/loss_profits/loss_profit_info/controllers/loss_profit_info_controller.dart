import 'package:electronics_pos/services/language/lang_keys.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../../../services/document_generator/excel_report_generator.dart';
import '../../../../../data/business/sales/sale_loss_profit_model.dart' as slp;
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/generate_pdf.dart';
import '../../../../../widgets/helper_widgets/loading_widget.dart';

class LossProfitInfoController extends GetxController {
  late final slp.LossProfit? lossProfit;

  @override
  void onInit() {
    lossProfit = Get.arguments?['data'];
    super.onInit();
  }

  String _getDate() {
    String _date = "";
    try {
      _date = DateFormat("dd/MM/yyyy").format(lossProfit!.saleDate!);
    } catch (e) {
      _date = DateTime.now().toString().substring(0, 10);
    }
    return _date;
  }

  Future<void> getPdfLossProfitReport() async {
    if (lossProfit == null) return;

    final _data = await Get.showOverlay(
      asyncFunction: () async => await generateLossProfitReportPdf(
        lossProfitData: [lossProfit!],
        fromDate: _getDate(),
        toDate: _getDate(),
      ),
      loadingWidget: const AcnooLoadingWidget(),
    );

    if (_data == null) {
      return showScaffoldToast(
        context: Get.context!,
        message: LangKeys.unableToGeneratePdfPleaseTryAgain.tr,
      );
    }
    await Share.shareXFiles([XFile(_data)], text: LangKeys.lossOrProfitReports.tr);
  }

  Future<void> getPdfReturnPurchaseReportExcel() async {
    if (lossProfit == null) return;

    final _data = await Get.showOverlay(
      asyncFunction: () async =>
          await AcnooExcelReportGenerator.generateLossProfitReport(
        [lossProfit!],
        fromDate: _getDate(),
        toDate: _getDate(),
      ),
      loadingWidget: AcnooLoadingWidget(),
    );

    if (_data == null) {
      return showScaffoldToast(
        context: Get.context!,
        message: LangKeys.unableToGeneratePdfPleaseTryAgain.tr,
      );
    }
    await Share.shareXFiles([XFile(_data)], text: LangKeys.lossOrProfitReports.tr);
  }
}
