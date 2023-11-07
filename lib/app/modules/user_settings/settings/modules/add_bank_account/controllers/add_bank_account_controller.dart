import 'package:electronics_pos/app/data/user_info/bank_accounts/banks_model.dart';
import 'package:electronics_pos/app/data/user_info/bank_accounts/banks_repo.dart';
import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

class AddBankAccountController extends GetxController {
  final bankRepo = BanksRepoSingleton.instance;

  //--------Form Fields Controller--------//
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late final TextEditingController accountHolderNameController =
      TextEditingController();
  late final TextEditingController bankNameController = TextEditingController();
  late final TextEditingController accountNumberController =
      TextEditingController();
  late final TextEditingController branchNameController =
      TextEditingController();
  late final TextEditingController routingNumberController =
      TextEditingController();
  late final TextEditingController openingBalanceController =
      TextEditingController();
  //--------Form Fields Controller--------//

  bool isEditMode = false;
  Bank? editBankValue;

  Future<void> checkIfEditMode(bool mode) async {
    if (mode) {
      // If in edit mode, try to get the value associated with the key
      var argumentValue = Get.arguments?["editBankValue"];

      // Check if the argumentValue is not null and is of type Product
      if (argumentValue != null && argumentValue is Bank) {
        editBankValue = argumentValue;

        accountHolderNameController.text = editBankValue?.holder ?? '';
        bankNameController.text = editBankValue?.name ?? '';
        accountNumberController.text = editBankValue?.account ?? '';
      }
    }
  }

  Future<void> handleAddingBank({
    Widget? loadingWidget,
    required Widget statusWidget,
  }) async {
    bool hasConnection = await InternetConnectionChecker().hasConnection;

    //Check If internet is available
    if (!hasConnection) {
      showScaffoldToast(
        context: Get.context!,
        message: "No internet connection",
      );
      return;
    }

    Get.showOverlay(
      asyncFunction: () async {
        Map<String, dynamic>? result = await bankRepo.addBankAccount(
          accountHolderName: accountHolderNameController.text,
          bankName: bankNameController.text,
          accountNumber: accountNumberController.text,
          type: "Bank",
        );

        if (result != null) {
          int statusCode = result["statusCode"];

          if (statusCode != 201) {
            showScaffoldToast(
              context: Get.context!,
              message: result["message"]?["message"],
            );
          } else {
            await bankRepo.updateBankList();
            Get.back();
          }
        }
      },
      loadingWidget: loadingWidget,
    );
  }

  Future<void> handleEditBank({
    Widget? loadingWidget,
    required Widget statusWidget,
    required int bankID,
  }) async {
    bool hasConnection = await InternetConnectionChecker().hasConnection;

    //Check If internet is available
    if (!hasConnection) {
      showScaffoldToast(
        context: Get.context!,
        message: "No internet connection",
      );
      return;
    }

    Get.showOverlay(
      asyncFunction: () async {
        Map<String, dynamic>? result = await bankRepo.updateBankAccount(
          bankID: bankID,
          accountHolderName: accountHolderNameController.text,
          bankName: bankNameController.text,
          accountNumber: accountNumberController.text,
          type: "Bank",
        );

        if (result != null) {
          int statusCode = result["statusCode"];

          if (statusCode != 426) {
            showScaffoldToast(
              context: Get.context!,
              message: result["message"]?["message"],
            );
          } else {
            await bankRepo.updateBankList();
            Get.back();
          }
        }
      },
      loadingWidget: loadingWidget,
    );
  }

  @override
  void onInit() {
    isEditMode = Get.arguments['isEditMode'] ?? false;
    checkIfEditMode(isEditMode).then((value) => update());

    super.onInit();
  }
}
