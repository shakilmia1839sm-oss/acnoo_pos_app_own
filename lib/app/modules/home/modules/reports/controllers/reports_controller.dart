import 'package:get/get.dart';

import 'package:electronics_pos/services/language/lang_keys.dart';

class ReportsController extends GetxController {
  List<Map<String, dynamic>> reportItems = [
    {
      "title": LangKeys.saleReport,
      "icon": "assets/images/report_icons/sale_report.svg",
      "navigation": "/sales-report",
      "hasFeature": true,
    },
    {
      "title": LangKeys.returnSalesReport,
      "icon": "assets/images/report_icons/return_sales.svg",
      "navigation": "/return-sales-report",
      "hasFeature": true,
    },
    {
      "title": LangKeys.purchaseReport,
      "icon": "assets/images/report_icons/purchase_report.svg",
      "navigation": "/purchase-report",
      "hasFeature": true,
    },

    {
      "title": LangKeys.returnPurchaseReport,
      "icon": "assets/images/report_icons/return_purchase.svg",
      "navigation": "/return-purchase-report",
      "hasFeature": true,
    },
    {
      "title": LangKeys.stockReport,
      "icon": "assets/images/report_icons/stock_report.svg",
      "navigation": "/stock-list",
      "hasFeature": true,
      "arguments": {'appbarTitle': "Stock Report"},
    },
    /*{
      "title": 'All Transactions',
      "icon": "assets/images/report_icons/all_transactions.svg",
      "navigation": "/all-transactions-report",
      "hasFeature": false,
    },*/
    {
      "title": LangKeys.profitAndLoss,
      "icon": "assets/images/report_icons/profit_loss.svg",
      "navigation": "/loss-profit-report",
      "hasFeature": true,
    },
    {
      "title": LangKeys.ledger,
      "icon": "assets/images/report_icons/ledger.svg",
      "navigation": '/ledger-list',
      "hasFeature": true,
      "arguments": {'fromReport': true},
    },
    {
      "title": LangKeys.dueReport,
      "icon": "assets/images/report_icons/due_report.svg",
      "navigation": "/due-list-report",
      "hasFeature": true,
    },
    {
      "title": LangKeys.dueCollection,
      "icon": "assets/images/report_icons/due_collection.svg",
      "navigation": "/due-collection-report",
      "hasFeature": true,
    },
    // {
    //   "title": 'Daily Collection',
    //   "icon": "assets/images/report_icons/daily_collection.svg",
    //   "navigation": "/daily-collection-report",
    //   "hasFeature": true,
    // },
    {
      "title": LangKeys.cashTransaction,
      "icon": "assets/images/report_icons/cashflow.svg",
      "navigation": "/cashflow-report",
      "hasFeature": true,
    },
    {
      "title": LangKeys.partyStatement,
      "icon": "assets/images/report_icons/party_statement.svg",
      "navigation": "/ledger-list",
      "hasFeature": true,
      "arguments": {
        'id': 'statement',
        'fromReport': false,
        'title': 'Select Party',
      },
    },
    /*{
      "title": 'All Parties Report',
      "icon": "assets/images/report_icons/all_parties.svg",
      "navigation": "/all-parties-report",
      "hasFeature": false,
    },
    {
      "title": 'Item Wise Discount',
      "icon": "assets/images/report_icons/item_wise_discount.svg",
      "navigation": "/item-wise-discount-report",
      "hasFeature": false,
    },*/
    {
      "title": LangKeys.expenseReport,
      "icon": "assets/images/report_icons/expense.svg",
      "navigation": "/expense-report",
      "hasFeature": true,
    },
    /*{
      "title": 'Expense Category Report',
      "icon": "assets/images/report_icons/expense_category.svg",
      "navigation": "/expense-category-report",
      "hasFeature": false,
    },*/
    {
      "title": LangKeys.incomeReport,
      "icon": "assets/images/report_icons/income.svg",
      "navigation": "/income-report",
      "hasFeature": true,
    },
    /*{
      "title": 'Income Category Report',
      "icon": "assets/images/report_icons/income_category.svg",
      "navigation": "/income-category-report",
      "hasFeature": false,
    },
    {
      "title": 'Loan Report',
      "icon": "assets/images/report_icons/loan.svg",
      "navigation": "/loan-statement-report",
      "hasFeature": false,
    },*/
  ];
}
