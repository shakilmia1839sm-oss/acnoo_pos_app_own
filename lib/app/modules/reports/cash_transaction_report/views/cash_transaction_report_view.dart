import 'package:flutter/material.dart';

import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:unicons/unicons.dart';

import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/constants.dart';
import '../controllers/cash_transaction_report_controller.dart';

class CashTransactionReportView extends StatelessWidget {
  const CashTransactionReportView({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder<CashTransactionReportController>(
      init: CashTransactionReportController(),
      builder: (controller) => Scaffold(),
    );
  }
}
