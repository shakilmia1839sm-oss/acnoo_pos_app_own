import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:unicons/unicons.dart';

import '../../../../../widgets/constants.dart';

class AcnooDashboardOverview extends StatefulWidget {
  const AcnooDashboardOverview({super.key});

  @override
  State<AcnooDashboardOverview> createState() => _AcnooDashboardOverviewState();
}

class _AcnooDashboardOverviewState extends State<AcnooDashboardOverview> {
  final List<String> filters = [
    'This Month',
    'Last Month',
    'This Year',
    'Last Year',
  ];

  RxString selectedSalesFilter = ''.obs;
  RxString selectedPurchaseFilter = ''.obs;
  RxString selectedlossProfitFilter = ''.obs;
  @override
  void initState() {
    super.initState();
    selectedSalesFilter.value = filters.first;
    selectedPurchaseFilter.value = filters.first;
    selectedlossProfitFilter.value = filters.first;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: REdgeInsets.fromLTRB(24, 16, 24, 24),
      child: Column(
        children: [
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
                      style: AcnooTextStyle.kSubtitleText
                          .copyWith(fontSize: 14.sp, color: AcnooAppColors.k03),
                      iconStyleData: IconStyleData(
                        iconSize: 16.sp,
                        icon: Icon(UniconsLine.angle_down),
                      ),
                      dropdownStyleData: DropdownStyleData(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                      selectedItemBuilder: (context) => filters
                          .map(
                            (e) => DropdownMenuItem(
                              child: Text(e, textAlign: TextAlign.right),
                            ),
                          )
                          .toList(),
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
                amount: 60000,
                title: 'Total Sales',
              ),
              RSizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: OverviewContainer(amount: 55000, title: 'Paid Sale'),
                  ),
                  RSizedBox(width: 10),
                  Expanded(
                    child: OverviewContainer(amount: 10000, title: 'Due Sale'),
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
                      style: AcnooTextStyle.kSubtitleText
                          .copyWith(fontSize: 14.sp, color: AcnooAppColors.k03),
                      iconStyleData: IconStyleData(
                        iconSize: 16.sp,
                        icon: Icon(UniconsLine.angle_down),
                      ),
                      dropdownStyleData: DropdownStyleData(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                      selectedItemBuilder: (context) => filters
                          .map(
                            (e) => DropdownMenuItem(
                              child: Text(e, textAlign: TextAlign.right),
                            ),
                          )
                          .toList(),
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
                amount: 60000,
                title: 'Total Purchase',
              ),
              RSizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: OverviewContainer(
                      bgColor: Color(0xffD6F1E0),
                      amount: 55000,
                      title: 'Paid Purchase',
                    ),
                  ),
                  RSizedBox(width: 10),
                  Expanded(
                    child: OverviewContainer(
                      bgColor: Color(0xffD6F1E0),
                      amount: 10000,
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
                      style: AcnooTextStyle.kSubtitleText
                          .copyWith(fontSize: 14.sp, color: AcnooAppColors.k03),
                      iconStyleData: IconStyleData(
                        iconSize: 16.sp,
                        icon: Icon(UniconsLine.angle_down),
                      ),
                      dropdownStyleData: DropdownStyleData(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                      selectedItemBuilder: (context) => filters
                          .map(
                            (e) => DropdownMenuItem(
                              child: Text(e, textAlign: TextAlign.right),
                            ),
                          )
                          .toList(),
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
                      amount: 55000,
                      title: 'Total Profit',
                    ),
                  ),
                  RSizedBox(width: 10),
                  Expanded(
                    child: OverviewContainer(
                      bgColor: Color(0xffFFDEDE),
                      amount: 10000,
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
                      style: AcnooTextStyle.kSubtitleText
                          .copyWith(fontSize: 14.sp, color: AcnooAppColors.k03),
                      iconStyleData: IconStyleData(
                        iconSize: 16.sp,
                        icon: Icon(UniconsLine.angle_down),
                      ),
                      dropdownStyleData: DropdownStyleData(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                      selectedItemBuilder: (context) => filters
                          .map(
                            (e) => DropdownMenuItem(
                              child: Text(e, textAlign: TextAlign.right),
                            ),
                          )
                          .toList(),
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
                      amount: 55000,
                      title: 'Total Expense ',
                    ),
                  ),
                  RSizedBox(width: 10),
                  Expanded(
                    child: OverviewContainer(
                      bgColor: Color(0xffFFDEDE),
                      amount: 10000,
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

class OverviewContainer extends StatelessWidget {
  const OverviewContainer({
    Key? key,
    this.bgColor,
    required this.amount,
    required this.title,
  }) : super(key: key);

  final Color? bgColor;
  final int amount;
  final String title;

  @override
  Widget build(BuildContext context) {
    //Number formatter
    String formatAmount(int amount) =>
        NumberFormat('#,###,###,###,###').format(amount);

    return Container(
      height: 72.h,
      width: double.infinity,
      alignment: Alignment.center,
      decoration: ShapeDecoration(
          color: bgColor ?? const Color(0xffEFDDFF),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r))),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "\$${formatAmount(amount)}",
            style: AcnooTextStyle.kSubtitleText
                .copyWith(fontWeight: FontWeight.w600),
          ),
          RSizedBox(height: 8),
          Text(
            title,
            style: AcnooTextStyle.kSubtitleText.copyWith(fontSize: 14.sp),
          ),
        ],
      ),
    );
  }
}
