import 'package:get/get.dart';

class ReportsController extends GetxController {
  List<Map<String, dynamic>> reportItems = [
    {
      "title": 'Sale Report',
      "icon": "assets/images/report_icons/sale_report.svg",
      "navigation": "/sales-report",
      "hasFeature": true,
    },
    {
      "title": 'Purchase Report',
      "icon": "assets/images/report_icons/purchase_report.svg",
      "navigation": "/purchase-report",
      "hasFeature": true,
    },
    {
      "title": 'Return Sales Report',
      "icon": "assets/images/report_icons/return_sales.svg",
      "navigation": "/return-sales-report",
      "hasFeature": true,
    },
    {
      "title": 'Return Purchase Report',
      "icon": "assets/images/report_icons/return_purchase.svg",
      "navigation": "/return-purchase-report",
      "hasFeature": true,
    },
    {
      "title": 'Stock Report',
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
      "title": 'Profit & Loss',
      "icon": "assets/images/report_icons/profit_loss.svg",
      "navigation": "/loss-profit-report",
      "hasFeature": true,
    },
    {
      "title": 'Ledger',
      "icon": "assets/images/report_icons/ledger.svg",
      "navigation": '/ledger-list',
      "hasFeature": true,
      "arguments": {'fromReport': true},
    },
    {
      "title": 'Due Report',
      "icon": "assets/images/report_icons/due_report.svg",
      "navigation": "/due-list-report",
      "hasFeature": true,
    },
    {
      "title": 'Due Collection',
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
    /*{
      "title": 'Cashflow',
      "icon": "assets/images/report_icons/cashflow.svg",
      "navigation": "/cashflow-report",
      "hasFeature": false,
    },*/
    {
      "title": 'Party Statement',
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
      "title": 'Expense Report',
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
      "title": 'Income Report',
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
