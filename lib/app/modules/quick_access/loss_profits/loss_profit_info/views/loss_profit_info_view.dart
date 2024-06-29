import 'package:electronics_pos/core/helpers/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../../../home/modules/home_screen/widgets/overview_container.dart';
import '../controllers/loss_profit_info_controller.dart';
import '../../../../../../services/language/lang_keys.dart';

class LossProfitInfoView extends StatelessWidget {
  const LossProfitInfoView({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder<LossProfitInfoController>(
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Text(controller.lossProfit?.party?.name ?? ''),
          actions: [
            Padding(
              padding: REdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                children: [
                  ReportGenBtn.excelIcon(
                    onTap: controller.getPdfReturnPurchaseReportExcel,
                  ),
                  RSizedBox(width: 16),
                  ReportGenBtn.pdfIcon(
                    onTap: controller.getPdfLossProfitReport,
                  ),
                  /*
                  RSizedBox(width: 16),
                  ReportGenBtn.printerIcon()
                  */
                ],
              ),
            )
          ],
        ),
        body: AcnooScaffoldContainer(
          topBar: Row(
            children: [
              Expanded(
                child: OverviewContainer(
                  amount: controller.lossProfit?.saleDetails
                          ?.fold<num>(0, (p, e) => p + (e.quantity ?? 0)) ??
                      0,
                  title: LangKeys.totalQuantity.tr,
                  bgColor: Color(0xffFFECD7),
                  showDollaSign: false,
                ),
              ),
              const Gap(8),
              Expanded(
                child: OverviewContainer(
                  amount: (controller.lossProfit?.saleDetails?.fold<num>(
                            0,
                            (p, e) =>
                                p +
                                ((e.lossProfit ?? 0) <= 0
                                    ? 0
                                    : (e.lossProfit ?? 0)),
                          ) ??
                          0)
                      .abs(),
                  title: LangKeys.totalProfit.tr,
                  bgColor: Color(0xffD7FFEE),
                ),
              ),
              const Gap(8),
              Expanded(
                child: OverviewContainer(
                  amount: (controller.lossProfit?.saleDetails?.fold<num>(
                            0,
                            (p, e) =>
                                p +
                                ((e.lossProfit ?? 0) >= 0
                                    ? 0
                                    : (e.lossProfit ?? 0)),
                          ) ??
                          0)
                      .abs(),
                  title: LangKeys.totalLoss.tr,
                  bgColor: Color(0xffFFD9D9),
                ),
              ),
            ],
          ).marginSymmetric(horizontal: 20, vertical: 16),
          child: Column(
            children: [
              // Invoice Info
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        LangKeys.sendTo.tr,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: AcnooAppColors.k02,
                            ),
                      ),
                      Text(
                        controller.lossProfit?.party?.name ?? '',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: AcnooAppColors.k02,
                            ),
                      ),
                      Text(
                        "${LangKeys.mobile.tr} : ${controller.lossProfit?.party?.phone ?? 'N/A'}",
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              fontSize: 13,
                              color: AcnooAppColors.kParagraphColor,
                            ),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        (controller.lossProfit?.prefix != null &&
                                controller.lossProfit?.invoice != null)
                            ? "#${controller.lossProfit?.prefix}${controller.lossProfit?.invoice}"
                            : 'N/A',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: AcnooAppColors.k02,
                            ),
                      ),
                      Text(
                        (controller.lossProfit?.saleDate) == null
                            ? "N/A"
                            : DateFormat('dd MMM yyyy').format(
                                controller.lossProfit!.saleDate!,
                              ),
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: AcnooAppColors.k02,
                            ),
                      ),
                      Text(
                        (controller.lossProfit?.saleDate) == null
                            ? "N/A"
                            : DateFormat('hh:mm a').format(
                                controller.lossProfit!.saleDate!,
                              ),
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              fontSize: 13,
                              color: AcnooAppColors.kParagraphColor,
                            ),
                      ),
                    ],
                  )
                ],
              ).marginSymmetric(vertical: 10, horizontal: 20),

              // Items
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      // Headers
                      Container(
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                          color: AcnooAppColors.kbg3,
                          borderRadius:
                              BorderRadius.vertical(top: Radius.circular(30)),
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 10,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: {
                            LangKeys.product.tr: TextAlign.start,
                            LangKeys.qty.tr: TextAlign.center,
                            LangKeys.profit.tr: TextAlign.center,
                            LangKeys.loss.tr: TextAlign.center,
                          }
                              .entries
                              .map(
                                (e) => Expanded(
                                  child: Text(
                                    e.key,
                                    textAlign: e.value,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          fontWeight: FontWeight.w500,
                                          color: AcnooAppColors.k02,
                                        ),
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                      ),

                      // Invoice Items
                      ...?controller.lossProfit?.saleDetails?.map(
                        (e) => Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: {
                            e.product?.name ?? 'N/A': TextAlign.start,
                            "${e.quantity ?? 'N/A'}": TextAlign.center,
                            "${AcnooUtils.businessCurrency}${(((e.lossProfit ?? 0) <= 0) ? 0 : e.lossProfit)?.abs().addCommaSeparator}":
                                TextAlign.center,
                            "${AcnooUtils.businessCurrency}${(((e.lossProfit ?? 0) >= 0) ? 0 : e.lossProfit)?.abs().addCommaSeparator}":
                                TextAlign.center,
                          }
                              .entries
                              .map(
                                (row) => Expanded(
                                  child: Text(
                                    row.key,
                                    textAlign: row.value,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall
                                        ?.copyWith(
                                          fontSize: 13,
                                          color: AcnooAppColors.k02,
                                        ),
                                  ),
                                ),
                              )
                              .toList(),
                        ).marginSymmetric(horizontal: 20, vertical: 5),
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
