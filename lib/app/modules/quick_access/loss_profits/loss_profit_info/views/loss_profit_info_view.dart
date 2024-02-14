import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../home/modules/home_screen/widgets/overview_container.dart';
import '../controllers/loss_profit_info_controller.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';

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
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                children: [
                  InkWell(
                    child: Container(
                      height: 30,
                      width: 30,
                      padding: EdgeInsets.all(5),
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
                  SizedBox(width: 16),
                  InkWell(
                    child: Container(
                      height: 30,
                      width: 30,
                      padding: EdgeInsets.all(5),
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
                  ),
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
                  amount: 50,
                  title: 'Total Qty',
                  bgColor: Color(0xffFFECD7),
                ),
              ),
              const Gap(8),
              Expanded(
                child: OverviewContainer(
                  amount: 50,
                  title: 'Total Profit',
                  bgColor: Color(0xffD7FFEE),
                ),
              ),
              const Gap(8),
              Expanded(
                child: OverviewContainer(
                  amount: 50,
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
                        controller.lossProfit?.invoice ?? 'N/A',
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
              ClipRRect(
                clipBehavior: Clip.antiAlias,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                child: DataTable(
                  headingRowColor:
                      MaterialStateProperty.all<Color?>(AcnooAppColors.kbg3),
                  headingRowHeight: 42,
                  headingTextStyle:
                      Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w500,
                            color: AcnooAppColors.k02,
                          ),
                  dataTextStyle:
                      Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AcnooAppColors.k02,
                          ),
                  columns: [
                    "Product",
                    "Quantity",
                    "Profit",
                    "Loss",
                  ].map((e) => DataColumn(label: Text(e))).toList(),
                  rows: controller.lossProfit?.saleDetails
                          ?.map(
                            (e) => DataRow(cells: [
                              DataCell(Text(e.product?.name ?? 'N/A')),
                              DataCell(Text("${e.quantity ?? 'N/A'}")),
                              DataCell(
                                Text(
                                  "\$${((e.lossProfit ?? 0) <= 0) ? 0 : e.lossProfit}",
                                ),
                              ),
                              DataCell(
                                Text(
                                  "\$${((e.lossProfit ?? 0) >= 0) ? 0 : e.lossProfit}",
                                ),
                              ),
                            ]),
                          )
                          .toList() ??
                      [],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
