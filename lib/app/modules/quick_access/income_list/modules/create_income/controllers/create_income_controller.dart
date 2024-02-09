import 'package:electronics_pos/app/data/business/income%20expense/income_expense_category_list_model.dart';
import 'package:electronics_pos/app/data/business/income%20expense/income_list_model.dart' as incomea;
import 'package:electronics_pos/app/modules/quick_access/income_list/controllers/income_list_controller.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../../../data/business/income expense/icome_repo.dart';
import '../../../../../../widgets/helper_widgets/loading_widget.dart';

class CreateIncomeController extends GetxController {
  final TextEditingController dateController = TextEditingController();
  final TextEditingController timeController = TextEditingController();
  final TextEditingController incomeTitleController = TextEditingController();
  final TextEditingController paymentController = TextEditingController();
  final TextEditingController noteController = TextEditingController();
  var selectedPaymentMethod = "Cash".obs;
  var isEditMode = false.obs;
  final incomeRepo = IncomeRepository.getInstance();
  late RxList<String> incomeCategory;
  var categoryList = <IncomeExpenseCategory>[].obs;
  var selectedCategory = IncomeExpenseCategory().obs;
  var incomeId = 0.obs;

  @override
  void onInit() {
    super.onInit();
    categoryList = Get.find<IncomeListController>().categoryList;
    try{
      isEditMode.value = Get.arguments['isEditMode'];
    }catch (e){

    }
    if(isEditMode.value){
      try{
        incomea.Data income = Get.arguments['editValue'];
        incomeId.value = income.id?.toInt() ?? 0;
        incomeTitleController.text = income.sector ?? "";
        paymentController.text = income.amount?.toString() ?? "";
        noteController.text = income.note ?? "";
        selectedPaymentMethod.value = income.paymentType ?? "";
        selectedCategory.value = income.incomeExpenseCategory == null ? categoryList.first : categoryList.firstWhere((element) => element.id == income.incomeExpenseCategoryId);
        dateController.text = DateFormat('dd/MM/yyyy').format(DateTime.parse(income.incomeDate!));
      }catch(e){

      }
    }else{
      selectedCategory.value = categoryList.value.first;
    }
    dateController.text = DateFormat('dd/MM/yyyy').format(DateTime.now());
    timeController.text = DateFormat('hh:mm a').format(DateTime.now());
  }

  saveIncome() async {

    Get.showOverlay(asyncFunction: () async {
      try{
        if(!isEditMode.value){
          await incomeRepo.createIncome(dateController.text, incomeTitleController.text, selectedCategory.value.id!.toString(), paymentController.text, selectedPaymentMethod.value
              , noteController.text);
        }else{
          await incomeRepo.updateIncome(dateController.text, incomeTitleController.text, selectedCategory.value.id!.toString(), paymentController.text, selectedPaymentMethod.value
              , noteController.text, incomeId.value.toString());
        }
        await Get.find<IncomeListController>().initOverviewData(Get.find<IncomeListController>().selectedFilterFrequency.value, "");
        Get.back();
      }catch(e){
        FlutterError(e.toString());
      }
    },  loadingWidget: AcnooLoadingWidget(),);

  }



}
