import 'package:electronics_pos/app/data/business/dashboard_overview/income_expense_overview_model.dart';
import 'package:electronics_pos/app/data/business/dashboard_overview/loss_profit_overview_model.dart';
import 'package:electronics_pos/app/data/business/dashboard_overview/overview_model.dart';
import 'package:electronics_pos/app/data/business/dashboard_overview/overview_repo.dart';
import 'package:electronics_pos/app/data/business/dashboard_overview/purchase_overview_model.dart';
import 'package:electronics_pos/app/data/business/dashboard_overview/sales_overview_model.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../../core/helpers/extensions.dart';
import '../../../../data/business/dashboard_overview/item_overview_model.dart';
import '../../../../data/business/dashboard_overview/sales_graph_data_model.dart';
import '../views/dashboard_view.dart';

class DashboardController extends GetxController {


  @override
  void onInit() {
    // initOverviewData();
    // saleOverviewData("Daily");
    // purchaseOverviewData("Daily");
    // lossProfitOverviewData("Daily");
    // incomeExpenseOverviewData("Daily");
    // saleGraphData("Weekly");
    // purchaseGraphData("Weekly");
    overviewData();
    super.onInit();
  }

  final overviewRepo = OverviewRepository.getInstance();
  final List<String> filters = [
    'Daily',
    'Weekly',
    'Monthly',
    'Yearly',
  ];

  final List<String> graphFilters = [
    'Weekly',
    'Monthly',
    'Yearly',
  ];

  var selectedlossProfitFilter = 'Daily';
  var selectedSalesFilter = 'Daily';
  var selectedPurchaseFilter = 'Daily';
  var selectedIncomeExpenseFilter = 'Daily';
  var selectedPurchaseGraphFilter = 'Weekly';
  String? fromDate;
  String? toDate;
  var selectedSalesGraphFilter = 'Monthly';
  var overviewModel = OverviewModel().obs;
  ItemOverviewModel itemOverviewModel = ItemOverviewModel();
  SalesOverviewModel salesOverviewModel = SalesOverviewModel();
  SalesGraphDataModel salesGraphModel = SalesGraphDataModel();
  PurchaseOverviewModel purchaseOverviewModel = PurchaseOverviewModel();
  LossProfitOverviewModel lossProfitOverviewModel = LossProfitOverviewModel();
  IncomeExpenseOverviewModel incomeExpenseOverviewModel = IncomeExpenseOverviewModel();
  var splineAreaData = <SplineAreaData>[].obs;
  var splineAreaPurchaseData = <SplineAreaData>[].obs;


  Future<void> overviewData() async {
    overviewModel.value = OverviewModel();
    splineAreaData.clear();
    splineAreaPurchaseData.clear();
    await overviewRepo.getOverview(fromDate ?? DateFormat("dd/MM/yyyy").format(DateTime.now().subtract(Duration(days: 30))), toDate ?? DateFormat("dd/MM/yyyy").format(DateTime.now())).then((itemData) {
      overviewModel.value = itemData ?? OverviewModel();
      if(itemData?.dataa?.purchasechart?[0].datac?.isNotEmpty ?? true){
        for(Datac element in itemData ?.dataa?.purchasechart?[0].datac ??[]){
          splineAreaPurchaseData.add(SplineAreaData(element.name!, element.totalAmount!.toDouble()));
          splineAreaPurchaseData.refresh();
        }
      }
      if(itemData?.dataa?.salechart?[0].datab?.isNotEmpty ?? true){
        for(Datab element in itemData ?.dataa?.salechart?[0].datab ??[]){
          splineAreaData.add(SplineAreaData(element.name!, element.totalAmount!.toDouble()));
          splineAreaData.refresh();
        }
      }
      update();
    });
  }

  Future<void> initOverviewData() async {
    await overviewRepo.getItemOverview().then((itemData) {
      itemOverviewModel = itemData ?? ItemOverviewModel();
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

  Future<void> saleGraphData(String filter) async {
    splineAreaData.clear();
    await overviewRepo.getSalesGraphOverview(getFromAndToDate(filter),filter.toLowerCase()).then((itemData) {
      if(itemData?.data?.data?.isNotEmpty ?? true){
        for(var element in itemData?.data?.data??[]){
          splineAreaData.add(SplineAreaData(element.name!, element.totalAmount!.toDouble()));
          splineAreaData.refresh();
        }
        update();
      }
    });
  }
  Future<void> purchaseGraphData(String filter) async {
    splineAreaPurchaseData.clear();
    await overviewRepo.getPurchaseGraphOverview(getFromAndToDate(filter),filter.toLowerCase()).then((itemData) {
      if(itemData?.data?.data?.isNotEmpty ?? true){
        for(var element in itemData ?.data?.data??[]){
          splineAreaPurchaseData.add(SplineAreaData(element.name!, element.totalAmount!.toDouble()));
          splineAreaPurchaseData.refresh();
        }
        update();
      }
    });
  }


  Future<void> purchaseOverviewData(String filter) async {
    purchaseOverviewModel = PurchaseOverviewModel();
    await overviewRepo.getPurchaseOverview(getFromAndToDate(filter)).then((itemData) {
      if(itemData?.data?.purchaseInfo?.isNotEmpty ?? true){
        purchaseOverviewModel = itemData ?? PurchaseOverviewModel();
        update();
      }
    });
  }

  Future<void> lossProfitOverviewData(String filter) async {
    lossProfitOverviewModel = LossProfitOverviewModel();
    await overviewRepo.getLossProfitOverview(getFromAndToDate(filter)).then((itemData) {
      if(itemData?.data?.lossProfitInfo?.isNotEmpty ?? true){
        lossProfitOverviewModel = itemData ?? LossProfitOverviewModel();
        update();
      }
    });
  }

  Future<void> incomeExpenseOverviewData(String filter) async {
    incomeExpenseOverviewModel = IncomeExpenseOverviewModel();
    await overviewRepo.getIncomeExpenseOverview(getFromAndToDate(filter)).then((itemData) {
        incomeExpenseOverviewModel = itemData ?? IncomeExpenseOverviewModel();
        update();
    });
  }

}
