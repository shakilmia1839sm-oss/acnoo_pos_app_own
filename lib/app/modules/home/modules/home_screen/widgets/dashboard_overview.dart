import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:electronics_pos/services/language/lang_keys.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:unicons/unicons.dart';
import '../../../../../../services/storage_service/local_storage_service.dart';
import '../../../../../data/business/dashboard_overview/overview_repo.dart';
import '../../../../../widgets/constants.dart';
import 'overview_container.dart';

class AcnooDashboardOverview extends StatefulWidget {
  const AcnooDashboardOverview({super.key});

  @override
  State<AcnooDashboardOverview> createState() => _AcnooDashboardOverviewState();
}

class _AcnooDashboardOverviewState extends State<AcnooDashboardOverview> {
  final List<String> filters = [
    LangKeys.monthly.tr,
    LangKeys.weekly.tr,
    LangKeys.monthly.tr,
    LangKeys.yearly.tr,
  ];

  String selectedSalesFilter = '';
  String selectedPurchaseFilter = '';
  String selectedlossProfitFilter = '';
  String selectedIncomeExpenseFilter = '';

  num totalItem = 0;
  num totalItemCategory = 0;
  num totalStockValue = 0;
  num lowStockItems = 0;
  num totalSale = 0;
  num paidSale = 0;
  num dueSale = 0;
  num totalPurchase = 0;
  num paidPurchase = 0;
  num duePurchase = 0;
  num totalProfit = 0;
  num totalLoss = 0;
  num totalExpense = 0;
  num totalIncome = 0;

  //------------------Providers------------------//
  final overviewRepo = OverviewRepository.getInstance();
  final _box = Get.find<AcnooLocalStorageService>();
  //------------------Providers------------------//
  final storageKeys = AcnooLocalStorageKeys();
  String token = '';

  @override
  void initState() {
    selectedSalesFilter = filters.first;
    selectedPurchaseFilter = filters.first;
    selectedlossProfitFilter = filters.first;
    selectedIncomeExpenseFilter = filters.first;
    token = _box.readData(storageKeys.bearerToken) ?? '';

    initOverviewData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
      child: Column(
        children: [
          //Total Item & Category
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                LangKeys.totalItemAndCategory.tr,
                style: AcnooTextStyle.kSubtitleText
                    .copyWith(fontSize: 18, fontWeight: FontWeight.w500),
              ),
              SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OverviewContainer(
                      bgColor: Color(0xffD6F1E0),
                      amount: totalItem,
                      title: LangKeys.totalItems.tr,
                      showDollaSign: false,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: OverviewContainer(
                      bgColor: Color(0xffFFE7CB),
                      amount: totalItemCategory,
                      title: LangKeys.itemCategory.tr,
                      showDollaSign: false,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24),
            ],
          ),

          //Stock Value
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    LangKeys.stockValue.tr,
                    style: AcnooTextStyle.kSubtitleText
                        .copyWith(fontSize: 18, fontWeight: FontWeight.w500),
                  ),

                  //Filter Dropdown
                  DropdownButtonHideUnderline(
                    child: DropdownButton2(
                      buttonStyleData:
                          ButtonStyleData(padding: EdgeInsets.zero),
                      style: AcnooTextStyle.kSubtitleText
                          .copyWith(fontSize: 14, color: AcnooAppColors.k03),
                      dropdownStyleData: DropdownStyleData(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                      customButton: Container(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        width: 122,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              selectedlossProfitFilter,
                              textAlign: TextAlign.end,
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            SizedBox(width: 6),
                            Icon(
                              UniconsLine.angle_down,
                              color: AcnooAppColors.k03,
                            )
                          ],
                        ),
                      ),
                      value: selectedlossProfitFilter,
                      items: filters
                          .map(
                            (e) => DropdownMenuItem(
                              child: Text(e),
                              value: e,
                            ),
                          )
                          .toList(),
                      onChanged: (value) => setState(
                        () => selectedlossProfitFilter = value!,
                      ),
                    ),
                  )
                ],
              ),
              // SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OverviewContainer(
                      bgColor: Color(0xffB9FDEC),
                      amount: totalStockValue,
                      title: LangKeys.stockValue.tr,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: OverviewContainer(
                      bgColor: Color(0xffFFD6E2),
                      amount: lowStockItems,
                      showDollaSign: false,
                      title: LangKeys.lowStock.tr,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24),
            ],
          ),

          //Sales Overview
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    LangKeys.salesOverview.tr,
                    style: AcnooTextStyle.kSubtitleText
                        .copyWith(fontSize: 18, fontWeight: FontWeight.w500),
                  ),

                  //Filter Dropdown
                  DropdownButtonHideUnderline(
                    child: DropdownButton2(
                      style: AcnooTextStyle.kSubtitleText
                          .copyWith(fontSize: 14, color: AcnooAppColors.k03),
                      dropdownStyleData: DropdownStyleData(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                      customButton: Container(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        width: 122,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              selectedSalesFilter,
                              textAlign: TextAlign.end,
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            SizedBox(width: 6),
                            Icon(
                              UniconsLine.angle_down,
                              color: AcnooAppColors.k03,
                            )
                          ],
                        ),
                      ),
                      value: selectedSalesFilter,
                      items: filters
                          .map(
                            (e) => DropdownMenuItem(
                              child: Text(e),
                              value: e,
                            ),
                          )
                          .toList(),
                      onChanged: (value) =>
                          setState(() => selectedSalesFilter = value!),
                    ),
                  )
                ],
              ),
              // SizedBox(height: 16),
              OverviewContainer(
                amount: totalSale,
                title: LangKeys.totalSales.tr,
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: OverviewContainer(
                      amount: paidSale,
                      title: LangKeys.paidSales.tr,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: OverviewContainer(
                      amount: dueSale,
                      title: LangKeys.dueSale.tr,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24),
            ],
          ),

          //Purchase Overview
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    LangKeys.purchaseOverflow.tr,
                    style: AcnooTextStyle.kSubtitleText
                        .copyWith(fontSize: 18, fontWeight: FontWeight.w500),
                  ),

                  //Filter Dropdown
                  DropdownButtonHideUnderline(
                    child: DropdownButton2(
                      style: AcnooTextStyle.kSubtitleText
                          .copyWith(fontSize: 14, color: AcnooAppColors.k03),
                      dropdownStyleData: DropdownStyleData(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                      customButton: Container(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        width: 122,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              selectedPurchaseFilter,
                              textAlign: TextAlign.end,
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            SizedBox(width: 6),
                            Icon(
                              UniconsLine.angle_down,
                              color: AcnooAppColors.k03,
                            )
                          ],
                        ),
                      ),
                      value: selectedPurchaseFilter,
                      items: filters
                          .map(
                            (e) => DropdownMenuItem(
                              child: Text(e),
                              value: e,
                            ),
                          )
                          .toList(),
                      onChanged: (value) =>
                          setState(() => selectedPurchaseFilter = value!),
                    ),
                  )
                ],
              ),
              // SizedBox(height: 16),
              OverviewContainer(
                bgColor: Color(0xffD6F1E0),
                amount: totalPurchase,
                title: LangKeys.totalPurchase.tr,
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: OverviewContainer(
                      bgColor: Color(0xffD6F1E0),
                      amount: paidPurchase,
                      title: LangKeys.paidPurchase.tr,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: OverviewContainer(
                      bgColor: Color(0xffD6F1E0),
                      amount: duePurchase,
                      title: LangKeys.duePurchase.tr,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24),
            ],
          ),

          //Loss / Profit Overview
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    LangKeys.lossOrProfitOverview.tr,
                    style: AcnooTextStyle.kSubtitleText
                        .copyWith(fontSize: 18, fontWeight: FontWeight.w500),
                  ),

                  //Filter Dropdown
                  DropdownButtonHideUnderline(
                    child: DropdownButton2(
                      buttonStyleData:
                          ButtonStyleData(padding: EdgeInsets.zero),
                      style: AcnooTextStyle.kSubtitleText
                          .copyWith(fontSize: 14, color: AcnooAppColors.k03),
                      dropdownStyleData: DropdownStyleData(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                      customButton: Container(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        width: 122,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              selectedlossProfitFilter,
                              textAlign: TextAlign.end,
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            SizedBox(width: 6),
                            Icon(
                              UniconsLine.angle_down,
                              color: AcnooAppColors.k03,
                            )
                          ],
                        ),
                      ),
                      value: selectedlossProfitFilter,
                      items: filters
                          .map(
                            (e) => DropdownMenuItem(
                              child: Text(e),
                              value: e,
                            ),
                          )
                          .toList(),
                      onChanged: (value) => setState(
                        () => selectedlossProfitFilter = value!,
                      ),
                    ),
                  )
                ],
              ),
              // SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OverviewContainer(
                      bgColor: Color(0xffFFE7CB),
                      amount: totalProfit,
                      title: LangKeys.totalProfit.tr,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: OverviewContainer(
                      bgColor: Color(0xffFFDEDE),
                      amount: totalLoss,
                      title: LangKeys.totalLoss.tr,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24),
            ],
          ),

          //Expense & Income Overview
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    LangKeys.expenseAndIncome.tr,
                    style: AcnooTextStyle.kSubtitleText
                        .copyWith(fontSize: 18, fontWeight: FontWeight.w500),
                  ),

                  //Filter Dropdown
                  DropdownButtonHideUnderline(
                    child: DropdownButton2(
                      buttonStyleData:
                          ButtonStyleData(padding: EdgeInsets.zero),
                      style: AcnooTextStyle.kSubtitleText
                          .copyWith(fontSize: 14, color: AcnooAppColors.k03),
                      dropdownStyleData: DropdownStyleData(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                      customButton: Container(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        width: 122,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              selectedIncomeExpenseFilter,
                              textAlign: TextAlign.end,
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            SizedBox(width: 6),
                            Icon(
                              UniconsLine.angle_down,
                              color: AcnooAppColors.k03,
                            )
                          ],
                        ),
                      ),
                      value: selectedIncomeExpenseFilter,
                      items: filters
                          .map(
                            (e) => DropdownMenuItem(
                              child: Text(e),
                              value: e,
                            ),
                          )
                          .toList(),
                      onChanged: (value) => setState(
                        () => selectedIncomeExpenseFilter = value!,
                      ),
                    ),
                  )
                ],
              ),
              // SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OverviewContainer(
                      bgColor: Color(0xffFFE7CB),
                      amount: totalExpense,
                      title: LangKeys.totalExpense.tr,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: OverviewContainer(
                      bgColor: Color(0xffD6F1E0),
                      amount: totalIncome,
                      title: LangKeys.totalIncome.tr,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24),
            ],
          ),
          FloatingActionButton(
            onPressed: () async {
              await initOverviewData().then((value) => setState(() {}));
            },
          )
        ],
      ),
    );
  }

  Future<void> initOverviewData() async {
    await overviewRepo.getItemOverview().then((itemData) {
      setState(() {
        if (itemData == null) return;
        print('called');

        totalItem = itemData.data?.product ?? 0;
        totalItemCategory = itemData.data?.productcategory ?? 0;
        totalStockValue = itemData.data?.productinfo?.totalSalePrice ?? 0;

        print(itemData.data?.product);
      });

    });


  }
}
