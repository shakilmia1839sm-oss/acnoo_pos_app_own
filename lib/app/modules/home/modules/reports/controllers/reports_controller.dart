import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';

class ReportsController extends GetxController {
  List<Map<String, dynamic>> reportItems = [
    {
      'title': 'Transaction',
      'icon': IconlyBold.document,
      'navigations': [
        {'title': 'Sale Report', 'navigation': '/sales-report'},
        {'title': 'Purchase Report', 'navigation': '/purchase-report'},
        {'title': 'Return Sales Report', 'navigation': '/return-sales-report'},
        {'title': 'Due Report', 'navigation': '/due-list-report'},
        {
          'title': 'Due Collection Report',
          'navigation': '/due-collection-report'
        },
        {'title': 'All Transactions', 'navigation': '/all-transactions-report'},
        {'title': 'Loss & Profit', 'navigation': '/loss-profit-report'},
        {'title': 'Cashflow', 'navigation': '/cashflow-report'},
      ]
    },
    {
      'title': 'Party Reports',
      'icon': IconlyBold.user_3,
      'navigations': [
        {'title': 'Party Statement', 'navigation': '/party-statement-report'},
        {'title': 'All Parties Ledger', 'navigation': '/all-parties-report'},
        {'title': 'Item Detail Report', 'navigation': '/item-detail-report'},
        {
          'title': 'Item Wise Discount',
          'navigation': '/item-wise-discount-report'
        },
      ]
    },
    {
      'title': 'Expense Reports',
      'icon': IconlyBold.activity,
      'navigations': [
        {'title': 'Expense Report', 'navigation': '/expense-report'},
        // {
        //   'title': 'Expense Category Report',
        //   'navigation': '/expense-category-report'
        // },
      ]
    },
    {
      'title': 'Income Reports',
      'icon': IconlyBold.wallet,
      'navigations': [
        {
          'title': 'Income Report',
          'navigation': '/income-report',
        },
        // {
        //   'title': 'Income Category Report',
        //   'navigation': '/income-category-report'
        // },
      ]
    },
    {
      'title': 'Loan Reports',
      'icon': FontAwesomeIcons.handHoldingDollar,
      'navigations': [
        {'title': 'Loan Statement', 'navigation': '/loan-statement-report'},
      ]
    }
  ];
}
