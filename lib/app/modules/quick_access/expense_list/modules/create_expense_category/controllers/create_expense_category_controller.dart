import 'package:electronics_pos/app/data/business/income%20expense/income_expense_category_list_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../data/business/income expense/icome_repo.dart';
import '../../../../../../widgets/helper_widgets/loading_widget.dart';
import '../../../controllers/expense_list_controller.dart';

class CreateExpenseCategoryController extends GetxController {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController categoryNameController = TextEditingController();

  var isEditMode = false.obs;

  var category = IncomeExpenseCategory().obs;

  @override
  void onInit() {
    super.onInit();
    isEditMode.value = Get.arguments['isEditMode'] ?? false;
    if(isEditMode.value){
      category.value = Get.arguments['editValue'];
      categoryNameController.text = category.value.name ?? "";
    }
    update();
  }
  final incomeRepo = IncomeRepository.getInstance();

  saveCategory(){
    Get.showOverlay(asyncFunction: () async {
      try{
        if(!isEditMode.value){
          await incomeRepo.createCategory("Expense", categoryNameController.text.trim());
        }else{
          await incomeRepo.updateCategory("Expense", categoryNameController.text.trim(), category.value.id!.toString());
        }
        await Get.find<ExpenseListController>().getIncomeExpenseCategory();
        Get.back();
      }catch(e){
        FlutterError(e.toString());
      }
    },  loadingWidget: AcnooLoadingWidget(),);
  }
}
