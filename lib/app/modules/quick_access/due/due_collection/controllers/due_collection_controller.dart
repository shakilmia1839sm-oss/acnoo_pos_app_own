import 'package:electronics_pos/app/data/business/sales/payment_type/payment_type_model.dart';
import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../../data/business/parties/parties_model.dart' as partyModel;

import '../../../../../data/business/due_list/due_list_model.dart';
import '../../../../../data/business/due_list/due_list_repo.dart';
import '../../../../../data/business/parties/parties_repo.dart';
import '../../../../../data/business/sales/payment_type/payment_type_repo.dart';

class DueCollectionController extends GetxController {
  GlobalKey<FormFieldState> invoiceDropdownKey = GlobalKey<FormFieldState>();
  //---------Api Repos----------//
  final partiesRepo = PartiesRepoSingleton.instance;
  final paymentTypeRepo = PaymentTypesRepoSingleton.instance;
  final dueListRepo = DueListRepoSingleton.instance;

  RxBool isLoading = false.obs;
  Future<void> getApiData() async {
    isLoading(true);
    bool _completed = await paymentTypeRepo.getPaymentTypes();
    isLoading(!_completed);
  }
  //---------Api Repos----------//

  //------------TextFormField Controller------------//
  late final TextEditingController dateController = TextEditingController();
  late final TextEditingController timeController = TextEditingController();
  late final TextEditingController partyListController =
      TextEditingController();
  late final TextEditingController paidAmountController =
      TextEditingController();
  //------------TextFormField Controller------------//

  //-----------Selected Data-----------//
  //Due Data
  Rx<DueData?> dueData = Rx<DueData?>(null);

  //Selected Party
  Rx<partyModel.Party?> selectedParty = Rx<partyModel.Party?>(null);

  //Selected Payment Type
  Rx<PaymentType?> selectedPaymentType = Rx<PaymentType?>(null);

  RxNum invoiceDueAmount = RxNum(0);
  RxNum dueAmount = RxNum(0);
  void handleDueCalculation(String value) {
    num _paidPaidAmount = num.tryParse(value) ?? 0;
    num _dueAmount = dueData.value?.payableDueAmount ?? 0;
    if (_paidPaidAmount > _dueAmount) {
      paidAmountController.clear();
      dueAmount(_dueAmount);
      showScaffoldToast(context: Get.context!, message: 'Invalid Paid Amount');
      return;
    }
    dueAmount(_dueAmount - _paidPaidAmount);
  }
  //-----------Selected Data-----------//

  //-------Due List Parties--------//
  List<partyModel.Party> duePartyList = [];
  void getDuePartyList() {
    List<partyModel.Party> _dueParties = partiesRepo.partiesList
        .where((party) =>
            dueListRepo.dueListModel?.data
                ?.any((element) => element.partyId == party.id) ??
            false)
        .toList();

    duePartyList = _dueParties;
  }
  //-------Due List Parties--------//

  //-------Party Due Data--------//
  RxList<DueData> partyDueData = <DueData>[].obs;
  void getPartyDue(partyModel.Party? party) {
    partyDueData.clear();

    if (party == null) return;

    for (var _dueData in dueListRepo.dueListModel!.data!) {
      if (_dueData.partyId == party.id) {
        partyDueData.addIf(!partyDueData.contains(_dueData), _dueData);
      }
    }
  }
  //-------Party Due Data--------//

  @override
  void onInit() async {
    dateController.text = DateFormat('dd MMM yyyy').format(DateTime.now());
    timeController.text = DateFormat('hh:mm a').format(DateTime.now());

    await getApiData().then((value) {
      getDuePartyList();
      selectedPaymentType(paymentTypeRepo.paymentTypes.first);
      update();
    });

    super.onInit();
  }
}
