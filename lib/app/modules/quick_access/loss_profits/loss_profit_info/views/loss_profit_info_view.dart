import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:electronics_pos/app/widgets/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';

import '../controllers/loss_profit_info_controller.dart';

class LossProfitInfoView extends GetView<LossProfitInfoController> {
  const LossProfitInfoView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(controller.customer.fullName),
        actions: [
          Padding(
            padding: REdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Row(
              children: [
                InkWell(
                  child: Container(
                    height: 30.h,
                    width: 30.h,
                    padding: REdgeInsets.all(5),
                    decoration: BoxDecoration(
                      // color: AcnooAppColors.kWhite.withOpacity(0.22),
                      border: Border.all(
                        color: AcnooAppColors.kWhite,
                        width: 2.5,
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
                    child:
                        Image.asset('assets/images/acnoo_assets/pdf_icon.png'),
                  ),
                ),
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
              ],
            ),
          )
        ],
      ),

      //Total Overview
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: REdgeInsets.symmetric(horizontal: 24, vertical: 12),
            color: AcnooAppColors.kbg3,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Total',
                  style:
                      AcnooTextStyle.kSubtitleText.copyWith(fontSize: 16.spMax),
                ),
                Text(
                  '7',
                  style:
                      AcnooTextStyle.kSubtitleText.copyWith(fontSize: 16.spMax),
                ),
                Text(
                  '\$60.0',
                  style:
                      AcnooTextStyle.kSubtitleText.copyWith(fontSize: 16.spMax),
                ),
                Text(
                  '\$60.0',
                  style:
                      AcnooTextStyle.kSubtitleText.copyWith(fontSize: 16.spMax),
                ),
              ],
            ),
          ),
          Container(
            padding: REdgeInsets.symmetric(horizontal: 24, vertical: 12),
            color: AcnooAppColors.kbg3,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Discount:',
                  style:
                      AcnooTextStyle.kSubtitleText.copyWith(fontSize: 16.spMax),
                ),
                Text(
                  '\$70.0',
                  style:
                      AcnooTextStyle.kSubtitleText.copyWith(fontSize: 16.spMax),
                ),
              ],
            ),
          ),
          Container(
            padding: REdgeInsets.symmetric(horizontal: 24, vertical: 12),
            color: AcnooAppColors.kbg3,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Total Profit',
                  style:
                      AcnooTextStyle.kSubtitleText.copyWith(fontSize: 16.spMax),
                ),
                Text(
                  '\$115.0',
                  style:
                      AcnooTextStyle.kSubtitleText.copyWith(fontSize: 16.spMax),
                ),
              ],
            ),
          )
        ],
      ),

      body: AcnooScaffoldContainer(
        topBar: Column(
          children: [
            //Invoice Header
            Padding(
              padding: REdgeInsets.fromLTRB(24, 24, 24, 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Send To',
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 13.spMax,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      RSizedBox.vertical(4),
                      Text(
                        controller.customer.fullName,
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 13.spMax,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      RSizedBox.vertical(4),
                      Text(
                        'Mobile: ${controller.customer.phoneNumber ?? ''}',
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 13.spMax,
                          color: AcnooAppColors.kParagraphColor,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'Invoice  #1120',
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 13.spMax,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      RSizedBox.vertical(4),
                      Text(
                        'Date: 25 oct 2022',
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 13.spMax,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      RSizedBox.vertical(4),
                      Text(
                        '10:30 AM',
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 13.spMax,
                          color: AcnooAppColors.kParagraphColor,
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(
                  dividerThickness: 0,
                  columnSpacing: ScreenUtil().screenWidth / 4.8,
                  headingRowColor:
                      MaterialStateProperty.all(AcnooAppColors.kbg),
                  columns: List.generate(
                    controller.header.length,
                    (index) => DataColumn(
                      label: Text(
                        controller.header[index],
                      ),
                    ),
                  ),
                  rows: List.generate(
                    controller.products.length,
                    (index) => DataRow(
                      cells: [
                        DataCell(
                          //Product Name
                          SizedBox(
                            width: 110.w,
                            child: Text(
                              controller.products[index]['title'],
                              style: AcnooTextStyle.kSubtitleText
                                  .copyWith(fontSize: 13.spMax),
                            ),
                          ),
                        ),
                        //Qty
                        DataCell(
                          Text(
                            controller.products[index]['quantity'].toString(),
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 13.spMax, color: AcnooAppColors.k02),
                          ),
                        ),

                        //Profit
                        DataCell(
                          Text(
                            "\$${controller.products[index]['profit']}",
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 13.spMax, color: AcnooAppColors.k02),
                          ),
                        ),
                        DataCell(
                          Text(
                            "${controller.products[index]['loss']}",
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 13.spMax, color: AcnooAppColors.k02),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
