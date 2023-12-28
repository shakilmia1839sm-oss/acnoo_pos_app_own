import 'package:electronics_pos/app/data/user_info/bank_accounts/banks_repo.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BankAccountsController extends GetxController {
  final bankRepo = BanksRepoSingleton.instance;

  RxBool isLoading = false.obs;

  Future<void> getBanks() async {
    isLoading(true);
    bool complete = await bankRepo.getBankList();
    complete ? isLoading(false) : isLoading(true);
  }

  Future<void> deleteBank(int bankID) async {
    await Get.showOverlay(
      asyncFunction: () async {
        try {
          await bankRepo.deleteBank(bankID);
          bankRepo.bankList.removeWhere((bank) => bank.id == bankID);
        } catch (e) {
          print("Error deleting bank: $e");
        }
      },
      loadingWidget: Center(
        child: CircularProgressIndicator(),
      ),
    ).then(
      (value) => update(),
    );
  }

  RxNum totalBalance = RxNum(0);
  void getBalance() {
    // bankRepo.bankList.fold(0, (previousValue, bank) => previousValue+ bank.);
  }

  @override
  void onInit() async {
    await getBanks().then((value) => update());
    super.onInit();
  }
}
