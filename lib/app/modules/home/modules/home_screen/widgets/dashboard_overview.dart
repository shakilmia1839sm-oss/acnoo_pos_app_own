import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:unicons/unicons.dart';

import '../../../../../widgets/constants.dart';
import 'overview_container.dart';

class AcnooDashboardOverview extends StatefulWidget {
  const AcnooDashboardOverview({Key? key, required this.overviewData})
      : super(key: key);

  final Map<String, dynamic> overviewData;

  @override
  State<AcnooDashboardOverview> createState() => _AcnooDashboardOverviewState();
}

class _AcnooDashboardOverviewState extends State<AcnooDashboardOverview> {
  late Map<String, dynamic> overviewData;

  final List<String> filters = [
    'Daily',
    'Weekly',
    'Monthly',
    'Yearly',
  ];

  RxString selectedSalesFilter = ''.obs;
  RxString selectedPurchaseFilter = ''.obs;
  RxString selectedlossProfitFilter = ''.obs;
  RxString selectedIncomeExpenseFilter = ''.obs;

  @override
  void initState() {
    overviewData = widget.overviewData;
    selectedSalesFilter.value = filters.first;
    selectedPurchaseFilter.value = filters.first;
    selectedlossProfitFilter.value = filters.first;
    selectedIncomeExpenseFilter.value = filters.first;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: REdgeInsets.fromLTRB(24, 16, 24, 24),
      child: Column(
        children: [
          //Total Item & Category
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Total Items & Category',
                style: AcnooTextStyle.kSubtitleText
                    .copyWith(fontSize: 18.sp, fontWeight: FontWeight.w500),
              ),
              RSizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OverviewContainer(
                      bgColor: Color(0xffD6F1E0),
                      amount: overviewData["Total Item"],
                      title: 'Total Items',
                      showDollaSign: false,
                    ),
                  ),
                  RSizedBox(width: 10),
                  Expanded(
                    child: OverviewContainer(
                      bgColor: Color(0xffFFE7CB),
                      amount: overviewData["Item Category"],
                      title: 'Item Category',
                      showDollaSign: false,
                    ),
                  ),
                ],
              ),
              RSizedBox(height: 24),
            ],
          ),

          //Stock Value
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Stock Value',
                    style: AcnooTextStyle.kSubtitleText
                        .copyWith(fontSize: 18.sp, fontWeight: FontWeight.w500),
                  ),

                  //Filter Dropdown
                  DropdownButtonHideUnderline(
                    child: DropdownButton2(
                      buttonStyleData:
                          ButtonStyleData(padding: EdgeInsets.zero),
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 14.spMax, color: AcnooAppColors.k03),
                      dropdownStyleData: DropdownStyleData(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                      customButton: Container(
                        padding: REdgeInsets.symmetric(vertical: 16),
                        width: 122.w,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              selectedlossProfitFilter.value,
                              textAlign: TextAlign.end,
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 14.spMax,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            RSizedBox.horizontal(6),
                            Icon(
                              UniconsLine.angle_down,
                              color: AcnooAppColors.k03,
                            )
                          ],
                        ),
                      ),
                      value: selectedlossProfitFilter.value,
                      items: filters
                          .map(
                            (e) => DropdownMenuItem(
                              child: Text(e),
                              value: e,
                            ),
                          )
                          .toList(),
                      onChanged: (value) => setState(
                        () => selectedlossProfitFilter.value = value!,
                      ),
                    ),
                  )
                ],
              ),
              // RSizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OverviewContainer(
                      bgColor: Color(0xffB9FDEC),
                      amount: overviewData["Stock Value"],
                      title: 'Stock value',
                    ),
                  ),
                  RSizedBox(width: 10),
                  Expanded(
                    child: OverviewContainer(
                      bgColor: Color(0xffFFD6E2),
                      amount: overviewData["Low Stock"],
                      showDollaSign: false,
                      title: 'Low stock',
                    ),
                  ),
                ],
              ),
              RSizedBox(height: 24),
            ],
          ),

          //Sales Overview
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Sales Overview',
                    style: AcnooTextStyle.kSubtitleText
                        .copyWith(fontSize: 18.sp, fontWeight: FontWeight.w500),
                  ),

                  //Filter Dropdown
                  DropdownButtonHideUnderline(
                    child: DropdownButton2(
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 14.spMax, color: AcnooAppColors.k03),

                      dropdownStyleData: DropdownStyleData(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                      // selectedItemBuilder: (context) => filters
                      //     .map(
                      //       (e) => DropdownMenuItem(
                      //         child: Text(e, textAlign: TextAlign.right),
                      //       ),
                      //     )
                      //     .toList(),

                      customButton: Container(
                        padding: REdgeInsets.symmetric(vertical: 16),
                        width: 122.w,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              selectedSalesFilter.value,
                              textAlign: TextAlign.end,
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 14.spMax,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            RSizedBox.horizontal(6),
                            Icon(
                              UniconsLine.angle_down,
                              color: AcnooAppColors.k03,
                            )
                          ],
                        ),
                      ),
                      value: selectedSalesFilter.value,
                      items: filters
                          .map(
                            (e) => DropdownMenuItem(
                              child: Text(e),
                              value: e,
                            ),
                          )
                          .toList(),
                      onChanged: (value) =>
                          setState(() => selectedSalesFilter.value = value!),
                    ),
                  )
                ],
              ),
              // RSizedBox(height: 16),
              OverviewContainer(
                amount: overviewData["Total Sales"],
                title: 'Total Sales',
              ),
              RSizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: OverviewContainer(
                      amount: overviewData["Paid Sale"],
                      title: 'Paid Sale',
                    ),
                  ),
                  RSizedBox(width: 10),
                  Expanded(
                    child: OverviewContainer(
                      amount: overviewData["Due Sale"],
                      title: 'Due Sale',
                    ),
                  ),
                ],
              ),
              RSizedBox(height: 24),
            ],
          ),

          //Purchase Overview
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Purchase Overview',
                    style: AcnooTextStyle.kSubtitleText
                        .copyWith(fontSize: 18.sp, fontWeight: FontWeight.w500),
                  ),

                  //Filter Dropdown
                  DropdownButtonHideUnderline(
                    child: DropdownButton2(
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 14.spMax, color: AcnooAppColors.k03),
                      dropdownStyleData: DropdownStyleData(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                      customButton: Container(
                        padding: REdgeInsets.symmetric(vertical: 16),
                        width: 122.w,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              selectedPurchaseFilter.value,
                              textAlign: TextAlign.end,
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 14.spMax,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            RSizedBox.horizontal(6),
                            Icon(
                              UniconsLine.angle_down,
                              color: AcnooAppColors.k03,
                            )
                          ],
                        ),
                      ),
                      value: selectedPurchaseFilter.value,
                      items: filters
                          .map(
                            (e) => DropdownMenuItem(
                              child: Text(e),
                              value: e,
                            ),
                          )
                          .toList(),
                      onChanged: (value) =>
                          setState(() => selectedPurchaseFilter.value = value!),
                    ),
                  )
                ],
              ),
              // RSizedBox(height: 16),
              OverviewContainer(
                bgColor: Color(0xffD6F1E0),
                amount: overviewData["Total Purchase"],
                title: 'Total Purchase',
              ),
              RSizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: OverviewContainer(
                      bgColor: Color(0xffD6F1E0),
                      amount: overviewData["Paid Purchase"],
                      title: 'Paid Purchase',
                    ),
                  ),
                  RSizedBox(width: 10),
                  Expanded(
                    child: OverviewContainer(
                      bgColor: Color(0xffD6F1E0),
                      amount: overviewData["Due Purchase"],
                      title: 'Due Purchase',
                    ),
                  ),
                ],
              ),
              RSizedBox(height: 24),
            ],
          ),

          //Loss / Profit Overview
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Loss / Profit Overview',
                    style: AcnooTextStyle.kSubtitleText
                        .copyWith(fontSize: 18.sp, fontWeight: FontWeight.w500),
                  ),

                  //Filter Dropdown
                  DropdownButtonHideUnderline(
                    child: DropdownButton2(
                      buttonStyleData:
                          ButtonStyleData(padding: EdgeInsets.zero),
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 14.spMax, color: AcnooAppColors.k03),
                      dropdownStyleData: DropdownStyleData(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                      customButton: Container(
                        padding: REdgeInsets.symmetric(vertical: 16),
                        width: 122.w,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              selectedlossProfitFilter.value,
                              textAlign: TextAlign.end,
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 14.spMax,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            RSizedBox.horizontal(6),
                            Icon(
                              UniconsLine.angle_down,
                              color: AcnooAppColors.k03,
                            )
                          ],
                        ),
                      ),
                      value: selectedlossProfitFilter.value,
                      items: filters
                          .map(
                            (e) => DropdownMenuItem(
                              child: Text(e),
                              value: e,
                            ),
                          )
                          .toList(),
                      onChanged: (value) => setState(
                        () => selectedlossProfitFilter.value = value!,
                      ),
                    ),
                  )
                ],
              ),
              // RSizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OverviewContainer(
                      bgColor: Color(0xffFFE7CB),
                      amount: overviewData["Total Profit"],
                      title: 'Total Profit',
                    ),
                  ),
                  RSizedBox(width: 10),
                  Expanded(
                    child: OverviewContainer(
                      bgColor: Color(0xffFFDEDE),
                      amount: overviewData["Total Loss"],
                      title: 'Total Loss',
                    ),
                  ),
                ],
              ),
              RSizedBox(height: 24),
            ],
          ),

          //Expense & Income Overview
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Expense & Income',
                    style: AcnooTextStyle.kSubtitleText
                        .copyWith(fontSize: 18.sp, fontWeight: FontWeight.w500),
                  ),

                  //Filter Dropdown
                  DropdownButtonHideUnderline(
                    child: DropdownButton2(
                      buttonStyleData:
                          ButtonStyleData(padding: EdgeInsets.zero),
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 14.spMax, color: AcnooAppColors.k03),
                      dropdownStyleData: DropdownStyleData(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                      customButton: Container(
                        padding: REdgeInsets.symmetric(vertical: 16),
                        width: 122.w,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              selectedIncomeExpenseFilter.value,
                              textAlign: TextAlign.end,
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 14.spMax,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            RSizedBox.horizontal(6),
                            Icon(
                              UniconsLine.angle_down,
                              color: AcnooAppColors.k03,
                            )
                          ],
                        ),
                      ),
                      value: selectedIncomeExpenseFilter.value,
                      items: filters
                          .map(
                            (e) => DropdownMenuItem(
                              child: Text(e),
                              value: e,
                            ),
                          )
                          .toList(),
                      onChanged: (value) => setState(
                        () => selectedIncomeExpenseFilter.value = value!,
                      ),
                    ),
                  )
                ],
              ),
              // RSizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OverviewContainer(
                      bgColor: Color(0xffFFE7CB),
                      amount: overviewData["Total Expense"],
                      title: 'Total Expense',
                    ),
                  ),
                  RSizedBox(width: 10),
                  Expanded(
                    child: OverviewContainer(
                      bgColor: Color(0xffD6F1E0),
                      amount: overviewData["Total Income"],
                      title: 'Total Income',
                    ),
                  ),
                ],
              ),
              RSizedBox(height: 24),
            ],
          ),
        ],
      ),
    );
  }
}
