import 'package:electronics_pos/app/data/business/dashboard_overview/income_expense_overview_model.dart';
import 'package:electronics_pos/app/data/business/dashboard_overview/loss_profit_overview_model.dart';
import 'package:electronics_pos/app/data/business/dashboard_overview/overview_repo.dart';
import 'package:electronics_pos/app/data/business/dashboard_overview/purchase_overview_model.dart';
import 'package:electronics_pos/app/data/business/dashboard_overview/sales_overview_model.dart';
import 'package:get/get.dart';

import '../../../../data/business/dashboard_overview/item_overview_model.dart';

class DashboardController extends GetxController {


  @override
  void onInit() {
    initOverviewData();
    saleOverviewData("Daily");
    purchaseOverviewData("Daily");
    lossProfitOverviewData("Daily");
    incomeExpenseOverviewData("Daily");
    super.onInit();
  }

  final overviewRepo = OverviewRepository.getInstance();
  final List<String> filters = [
    'Daily',
    'Weekly',
    'Monthly',
    'Yearly',
  ];
  var selectedlossProfitFilter = 'Daily';
  var selectedSalesFilter = 'Daily';
  var selectedPurchaseFilter = 'Daily';
  var selectedIncomeExpenseFilter = 'Daily';
  ItemOverviewModel itemOverviewModel = ItemOverviewModel();
  SalesOverviewModel salesOverviewModel = SalesOverviewModel();
  PurchaseOverviewModel purchaseOverviewModel = PurchaseOverviewModel();
  LossProfitOverviewModel lossProfitOverviewModel = LossProfitOverviewModel();
  IncomeExpenseOverviewModel incomeExpenseOverviewModel = IncomeExpenseOverviewModel();

  DateTime getFromAndToDate(String filter){
    switch(filter){
      case "Daily":
        return DateTime.now();
      case "Weekly":
        return DateTime.now().subtract(Duration(days: 7));
      case "Monthly":
        return DateTime.now().subtract(Duration(days: 30));
      case "Yearly":
        return DateTime.now().subtract(Duration(days: 365));
      default:
        return DateTime.now();
    }
  }

  Future<void> initOverviewData() async {
    await overviewRepo.getItemOverview().then((itemData) {
      itemOverviewModel = itemData!;
      update();
      });
  }

  Future<void> saleOverviewData(String filter) async {
    salesOverviewModel = SalesOverviewModel();
    await overviewRepo.getSalesOverview(getFromAndToDate(filter)).then((itemData) {
      if(itemData!.data!.saleInfo!.isNotEmpty){
        salesOverviewModel = itemData;
        update();
      }
    });
  }


  Future<void> purchaseOverviewData(String filter) async {
    purchaseOverviewModel = PurchaseOverviewModel();
    await overviewRepo.getPurchaseOverview(getFromAndToDate(filter)).then((itemData) {
      if(itemData!.data!.purchaseInfo!.isNotEmpty){
        purchaseOverviewModel = itemData;
        update();
      }
    });
  }

  Future<void> lossProfitOverviewData(String filter) async {
    lossProfitOverviewModel = LossProfitOverviewModel();
    await overviewRepo.getLossProfitOverview(getFromAndToDate(filter)).then((itemData) {
      if(itemData!.data!.lossProfitInfo!.isNotEmpty){
        lossProfitOverviewModel = itemData;
        update();
      }
    });
  }

  Future<void> incomeExpenseOverviewData(String filter) async {
    incomeExpenseOverviewModel = IncomeExpenseOverviewModel();
    await overviewRepo.getIncomeExpenseOverview(getFromAndToDate(filter)).then((itemData) {
        incomeExpenseOverviewModel = itemData!;
        update();
    });
  }

}
