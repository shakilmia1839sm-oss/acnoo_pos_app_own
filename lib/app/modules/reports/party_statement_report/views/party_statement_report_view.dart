import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../widgets/constants.dart';
import '../../../../widgets/common_widgets.dart';
import '../controllers/party_statement_report_controller.dart';

class PartyStatementReportView extends StatelessWidget {
  const PartyStatementReportView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PartyStatementReportController>(
      builder: (controller) => LayoutBuilder(
        builder: (context, constraints) {
          final _size = constraints.biggest;

          return Scaffold(
            appBar: AppBar(
              title: const Text('Party Statement'),
              actions: [
                Padding(
                  padding: REdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  child: Row(
                    children: [
                      InkWell(
                        // onTap: controller.getPdfSaleReportExcel,
                        child: Container(
                          height: 30.h,
                          width: 30.h,
                          padding: REdgeInsets.all(5),
                          decoration: BoxDecoration(
                            // color: AcnooAppColors.kWhite.withOpacity(0.22),
                            border: Border.all(
                              color: AcnooAppColors.kWhite,
                              width: 1.2,
                              strokeAlign: BorderSide.strokeAlignOutside,
                            ),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Image.asset(
                              'assets/images/acnoo_assets/sheet_icon.png'),
                        ),
                      ),
                      RSizedBox.horizontal(16),
                      InkWell(
                        // onTap: controller.getPdfSalesReport,
                        child: Container(
                          height: 30.h,
                          width: 30.h,
                          padding: REdgeInsets.all(5),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: AcnooAppColors.kWhite,
                              width: 1.2,
                              strokeAlign: BorderSide.strokeAlignOutside,
                            ),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Image.asset(
                              'assets/images/acnoo_assets/pdf_icon.png'),
                        ),
                      ),

                      /*
                  RSizedBox.horizontal(16),
                  InkWell(
                    child: Container(
                      height: 30.h,
                      width: 30.h,
                      padding: REdgeInsets.all(5),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: AcnooAppColors.kWhite,
                          width: 1.2,
                          strokeAlign: BorderSide.strokeAlignOutside,
                        ),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Image.asset(
                          'assets/images/acnoo_assets/printer_icon.png'),
                    ),
                  ),
                  */
                    ],
                  ),
                )
              ],
            ),
            body: AcnooScaffoldContainer(
              child: SizedBox(),
            ),
          );
        },
      ),
    );
  }
}
