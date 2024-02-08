import 'package:get/get.dart';

class ReportsController extends GetxController {
  List<Map<String, dynamic>> reportItems = [
    {
      "title": 'Sale Report',
      "icon": "assets/images/report_icons/sale_report.svg",
      "navigation": "/sales-report",
    },
    {
      "title": 'Purchase Report',
      "icon": "assets/images/report_icons/purchase_report.svg",
      "navigation": "/purchase-report",
    },
    {
      "title": 'Return Sales Report',
      "icon": "assets/images/report_icons/return_sales.svg",
      "navigation": "/return-sales-report",
    },
    {
      "title": 'All Transactions',
      "icon": "assets/images/report_icons/all_transactions.svg",
      "navigation": "/all-transactions-report",
    },
    {
      "title": 'Profit & Loss',
      "icon": "assets/images/report_icons/profit_loss.svg",
      "navigation": "/loss-profit-report",
    },
    {
      "title": 'Ledger',
      "icon": "assets/images/report_icons/ledger.svg",
      "navigation": null,
    },
    {
      "title": 'Due Report',
      "icon": "assets/images/report_icons/due_report.svg",
      "navigation": "/due-list-report",
    },
    {
      "title": 'Due Collection',
      "icon": "assets/images/report_icons/due_collection.svg",
      "navigation": "/due-collection-report",
    },
    {
      "title": 'Cashflow',
      "icon": "assets/images/report_icons/cashflow.svg",
      "navigation": "/cashflow-report",
    },
    {
      "title": 'Party Statement',
      "icon": "assets/images/report_icons/party_statement.svg",
      "navigation": "/party-statement-report",
    },
    {
      "title": 'All Parties Report',
      "icon": "assets/images/report_icons/all_parties.svg",
      "navigation": "/all-parties-report",
    },
    {
      "title": 'Item Wise Discount',
      "icon": "assets/images/report_icons/item_wise_discount.svg",
      "navigation": "/item-wise-discount-report",
    },
    {
      "title": 'Expense Report',
      "icon": "assets/images/report_icons/expense.svg",
      "navigation": "/expense-report",
    },
    {
      "title": 'Expense Category Report',
      "icon": "assets/images/report_icons/expense_category.svg",
      "navigation": "/expense-category-report",
    },
    {
      "title": 'Income Report',
      "icon": "assets/images/report_icons/income.svg",
      "navigation": "/income-report",
    },
    {
      "title": 'Income Category Report',
      "icon": "assets/images/report_icons/income_category.svg",
      "navigation": "/income-category-report",
    },
    {
      "title": 'Loan Report',
      "icon": "assets/images/report_icons/loan.svg",
      "navigation": "/loan-statement-report",
    },
  ];
}
