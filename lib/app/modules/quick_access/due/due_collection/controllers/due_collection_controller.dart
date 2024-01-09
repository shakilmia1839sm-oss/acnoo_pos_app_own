import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../../data/business/due_list/due_list_model.dart';
import '../../../../../data/business/due_list/due_list_repo.dart';
import '../../../../../data/business/parties/parties_model.dart' as partyModel;
import '../../../../../data/business/parties/parties_repo.dart';
import '../../../../../data/business/sales/payment_type/payment_type_model.dart';
import '../../../../../data/business/sales/payment_type/payment_type_repo.dart';
import '../../../../../data/business/sales/sale/sales_repo.dart';
import '../../../../../data/user_info/bank_accounts/banks_repo.dart';
import '../../../../../data/user_info/user_info_repo.dart';
import '../../../../../shared_controller/image_picker_controller.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../due_list/controllers/due_list_controller.dart';

class DueCollectionController extends GetxController {
  GlobalKey<FormFieldState> invoiceDropdownKey = GlobalKey<FormFieldState>();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  //---------Api Repos----------//
  final partiesRepo = PartiesRepoSingleton.instance;
  final paymentTypeRepo = PaymentTypesRepoSingleton.instance;
  final dueListRepo = DueListRepoSingleton.instance;
  final userInfoRepo = UserInfoRepoSingleton.instance;
  final saleRepo = SalesRepoSingleton.instance;
  final bankRepo = BanksRepoSingleton.instance;

  RxBool isLoading = false.obs;
  Future<void> getApiData() async {
    isLoading(true);
    bool _completed = await paymentTypeRepo.getPaymentTypes() &&
        await bankRepo.getBankList() &&
        await dueListRepo.getDueList();

    isLoading(!_completed);
  }
  //---------Api Repos----------//

  //-----------Image Picker Functions----------//
  final imagePickerController =
      Get.put<AcnooImagePickerController>(AcnooImagePickerController());
  Rx<File?> image = Rx<File?>(null);
  void pickImage(bool isCamera) async {
    final tempImage = isCamera
        ? await imagePickerController.cameraImage()
        : await imagePickerController.galleryImage();

    if (tempImage != null) {
      image(tempImage);
      update();
    }
  }
  //-----------Image Picker Functions----------//

  //------------TextFormField Controller------------//
  late final TextEditingController dateController = TextEditingController();
  late final TextEditingController timeController = TextEditingController();
  late final TextEditingController partyListController =
      TextEditingController();
  late final TextEditingController paidAmountController =
      TextEditingController();

  late final TextEditingController bankTransactionIDController =
      TextEditingController();
  late final TextEditingController mobileBankTransactionIDController =
      TextEditingController();

  late final TextEditingController descriptionController =
      TextEditingController();
  //------------TextFormField Controller------------//

  //-----------Selected Data-----------//

  //Get Single Due data from Due List
  bool singleCollect = false;
  void handleSingleCollect() {
    singleCollect = Get.arguments?['singleCollect'] ?? false;

    // if (!singleCollect) return;
    // var _data = Get.arguments?['dueData'];
    // if (_data != null && _data is DueData) {
    //   partyListController.text = _data.party?.name ?? '';

    //   final _party = partiesRepo.partiesList
    //       .firstWhere((element) => element.id == _data.partyId);

    //   getPartyDue(_party);
    //   invoiceDueAmount(_data.payableDueAmount);
    //   dueAmount(_data.payableDueAmount);
    //   dueData(_data);
    // }
  }

  //Due Data
  Rx<String?> dueData = Rx<String?>(null);

  //Selected Party
  Rx<partyModel.Party?> selectedParty = Rx<partyModel.Party?>(null);

  //Selected Payment Type
  Rx<PaymentType?> selectedPaymentType = Rx<PaymentType?>(null);
  int? selectedBank;
  int? selectedMobileBank;

  RxNum invoiceDueAmount = RxNum(0);
  RxNum dueAmount = RxNum(0);
  void handleDueCalculation(String value) {
    num _paidPaidAmount = num.tryParse(value) ?? 0;
    num _dueAmount = 0; //dueData.value?.payableDueAmount ?? 0;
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
    // List<partyModel.Party> _dueParties = partiesRepo.partiesList
    //     .where((party) =>
    //         dueListRepo.dueListModel?.data?.data
    //             ?.any((element) => element.partyId == party.id) ??
    //         false)
    //     .toList();

    // duePartyList = _dueParties;
  }
  //-------Due List Parties--------//

  //-------Party Due Data--------//
  RxList<String> partyDueData = <String>[].obs;
  void getPartyDue(partyModel.Party? party) {
    // partyDueData.clear();

    // if (party == null) return;

    // for (var _dueData in dueListRepo.dueListModel!.data!.data!) {
    //   if (_dueData.partyId == party.id) {
    //     partyDueData.addIf(!partyDueData.contains(_dueData), _dueData);
    //   }
    // }
  }
  //-------Party Due Data--------//

  //-------Handle Due Collection--------//
  void handleDueCollect({
    Widget? loadingWidget,
    required Widget statusWidget,
  }) {
    int? _bankId;
    String? _transactionID;

    // Check Payment id
    switch (selectedPaymentType.value!.id) {
      // Bank Payment
      case 2:
        {
          _bankId = selectedBank;
          _transactionID = bankTransactionIDController.text;
        }
        break;

      // Mobile Bank Payment
      case 4:
        {
          _bankId = selectedMobileBank;
          _transactionID = mobileBankTransactionIDController.text;
        }
        break;
    }

    Get.showOverlay(
      asyncFunction: () async {
        Map<String, dynamic>? result = await dueListRepo.collectDue(
          saleID: 2, //dueData.value!.id!,
          userID: userInfoRepo.userInfo!.id!,
          paidAmount: num.tryParse(paidAmountController.text) ?? 0,
          collectDate: dateController.text,
          paymentTypeID: selectedPaymentType.value!.id,
          bankID: _bankId,
          transactionID: _transactionID,
          note: descriptionController.text,
          image: image.value,
        );

        if (result != null) {
          int statusCode = result["statusCode"];

          if (statusCode != 201) {
            print(result['message']);
            showScaffoldToast(
              context: Get.context!, message: 'Error', //result["message"],
            );
          } else {
            await dueListRepo.updateDueList();
            await saleRepo.updateSalesList();
            await partiesRepo.updatePartiesList();
            var _dueListPage = Get.find<DueListController>();
            _dueListPage.pagingController.refresh();

            Get.dialog(
              statusWidget,
              barrierDismissible: false,
            );
          }
        }
      },
      loadingWidget: loadingWidget,
    );
  }

  @override
  void onInit() async {
    dateController.text = DateFormat('dd/MM/yyyy').format(DateTime.now());
    timeController.text = DateFormat('hh:mm a').format(DateTime.now());

    await getApiData().then((value) {
      getDuePartyList();
      selectedPaymentType(paymentTypeRepo.paymentTypes.first);

      handleSingleCollect();
      update();
    });

    super.onInit();
  }
}
