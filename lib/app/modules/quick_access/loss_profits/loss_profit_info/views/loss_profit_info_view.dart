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
                  InkWell(
                    onTap: controller.getPdfReturnPurchaseReportExcel,
                    child: Container(
                      height: 30.w,
                      width: 30.w,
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
                  RSizedBox(width: 16),
                  InkWell(
                    onTap: controller.getPdfLossProfitReport,
                    child: Container(
                      height: 30.w,
                      width: 30.w,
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
                  SizedBox(width: 16),
                  InkWell(
                    child: Container(
                      height: 30,
                      width: 30,
                      padding: EdgeInsets.all(5),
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
                  )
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
                  title: 'Total Qty',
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
                  title: 'Total Profit',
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
                  title: 'Total Loss',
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
                        'Send To',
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
                        "Mobile : ${controller.lossProfit?.party?.phone ?? 'N/A'}",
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
                            "Product": TextAlign.start,
                            "Quantity": TextAlign.center,
                            "Profit": TextAlign.center,
                            "Loss": TextAlign.center,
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
