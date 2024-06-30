import 'dart:io';

import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../../../core/helpers/extensions.dart';
import '../../../../../../services/language/lang_keys.dart';
import '../../../../../data/business/due_list/due_invoice_model.dart' as dInv;
import '../../../../../data/business/due_list/due_list_model.dart' as dlm;
import '../../../../../data/business/due_list/due_list_repo.dart';
import '../../../../../data/business/parties/parties_repo.dart';
import '../../../../../data/business/sales/payment_type/payment_type_model.dart';
import '../../../../../data/business/sales/payment_type/payment_type_repo.dart';
import '../../../../../data/business/sales/sale/sales_repo.dart';
import '../../../../../data/user_info/bank_accounts/banks_repo.dart';
import '../../../../../data/user_info/user_info_repo.dart';
import '../../../../../shared_controller/image_picker_controller.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../purchase/purchase_list/controllers/purchase_list_controller.dart';
import '../../../sales/sales_list/controllers/sales_list_controller.dart';
import '../../due_list/controllers/due_list_controller.dart';
import '../../model/due_model.dart' as dd;

class DueCollectionController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final invoiceState = GlobalKey<FormFieldState<List<dd.DueData>>>();

  //---------Api Repos----------//
  final paymentTypeRepo = PaymentTypesRepoSingleton.instance;
  final dueListRepo = DueListRepoSingleton.instance;
  final userInfoRepo = UserInfoRepoSingleton.instance;
  final saleRepo = SalesRepoSingleton.instance;
  final bankRepo = BanksRepoSingleton.instance;
  final partiesRepo = PartiesRepoSingleton.instance;
  //---------Api Repos----------//

  RxBool isLoading = false.obs;
  Future<void> getApiData() async {
    isLoading(true);
    bool _completed = await paymentTypeRepo.getPaymentTypes();
    isLoading(!_completed);

    bankRepo.getBankList();
    dueListRepo.getDueList();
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
  late final dateController = TextEditingController();
  late final timeController = TextEditingController();
  late final partyListController = TextEditingController();
  late final paidAmountController = TextEditingController();

  late final bankTransactionIDController = TextEditingController();
  late final mobileBankTransactionIDController = TextEditingController();

  late final descriptionController = TextEditingController();
  RxBool isReceived = false.obs;
  //------------TextFormField Controller------------//

  //-----------Selected Data-----------//

  //Get Single Due data from Due List
  bool singleCollect = false;
  Future<void> handleSingleCollect() async {
    singleCollect = Get.arguments?['singleCollect'] ?? false;
    if (!singleCollect) return;

    var _data = Get.arguments?['dueData'];
    if (_data != null && _data is dd.DueData) {
      dueInvoice.value.add(_data);

      getPartyDue(dueInvoice.value.firstOrNull?.party);
      selectedParty.value = _data.party;
      partyListController.text = selectedParty.value?.name ?? '';
      invoiceDueAmount(_data.currentDueAmount);
      remainingDue(_data.currentDueAmount);
    } else {
      final _partyId = Get.arguments?["partyId"];
      await getCustomerList().then(
        (_) => selectedParty.value = customerList.firstWhereOrNull(
          (party) => party.id == _partyId,
        ),
      );
      if (selectedParty.value != null) {
        partyListController.text = selectedParty.value?.name ?? '';
        invoiceDueAmount(selectedParty.value?.balance?.abs());
      }
    }
  }

  //Due Data
  RxList<dd.DueData?> dueInvoice = RxList<dd.DueData?>([]);

  //Selected Party
  Rx<dlm.DueParty?> selectedParty = Rx<dlm.DueParty?>(null);

  //Selected Payment Type
  Rx<PaymentType?> selectedPaymentType = Rx<PaymentType?>(null);
  int? selectedBank;
  int? selectedMobileBank;

  RxNum invoiceDueAmount = RxNum(0);
  RxNum remainingDue = RxNum(0);
  void handleDueCalculation(String value) {
    num _paidPaidAmount = num.tryParse(value) ?? 0;

    final _dueAmount = dueInvoice.fold<num>(0, (p, eV) {
      if (eV == null) return ((selectedParty.value?.balance ?? 0).abs()) + p;
      return p + (eV.currentDueAmount ?? 0);
    });

    if (_paidPaidAmount > _dueAmount) {
      paidAmountController.clear();
      remainingDue(_dueAmount);
      showScaffoldToast(context: Get.context!, message: 'Invalid Paid Amount');
      return;
    }
    remainingDue(_dueAmount - _paidPaidAmount);
  }
  //-----------Selected Data-----------//

  //-------Due List Parties--------//
  RxList<dlm.DueParty> customerList = RxList<dlm.DueParty>([]);
  // ignore: unused_field
  late final Worker _debounceWorker;
  Rx<String?> searchKey = Rx<String?>(null);
  Future<void> getCustomerList({String? query}) async {
    try {
      var _data = await dueListRepo.searchDueList(
        searchQuery: query,
      );

      if (_data == null) {
        customerList([]);
        return;
      }

      var _dataList = _data["data"] as dlm.DueListModel?;

      customerList(_dataList?.data?.dueParties ?? <dlm.DueParty>[]);
    } catch (error) {
      print('Error fetching customer list: $error');
      customerList([]);
    }
  }
  //-------Due List Parties--------//

  //-------Party Due Data--------//
  RxList<dd.DueData> partyDueData = <dd.DueData>[].obs;
  void getPartyDue(dlm.DueParty? party) {
    partyDueData.clear();
    if (party == null) return;

    if (party.partyType == "1") {
      if (party.balance?.isNegative == true) {
        partyDueData.add(_addOpeningDue(party));
      }

      for (var dueInv in party.purchase ?? <dlm.Purchase>[]) {
        final _invoice = (dueInv.invoice != null && dueInv.prefix != null)
            ? "${dueInv.prefix}${dueInv.invoice}"
            : null;
        partyDueData.add(dd.DueData(
          party: party,
          invoiceID: dueInv.id,
          invoiceNumber: _invoice,
          currentDueAmount: dueInv.payableDueAmount ?? 0,
          dueType: dd.DueType.PURCHASE,
        ));
      }
    } else {
      if (party.balance?.isNegative == true) {
        partyDueData.add(_addOpeningDue(party));
      }
      for (var dueInv in party.sales ?? <dlm.Purchase>[]) {
        final _invoice = (dueInv.invoice != null && dueInv.prefix != null)
            ? "${dueInv.prefix}${dueInv.invoice}"
            : null;
        partyDueData.add(dd.DueData(
          party: party,
          invoiceID: dueInv.id,
          invoiceNumber: _invoice,
          currentDueAmount: dueInv.payableDueAmount ?? 0,
          dueType: dd.DueType.SALES,
        ));
      }
    }
  }

  dd.DueData _addOpeningDue(dlm.DueParty dueParty) {
    return dd.DueData(
      dueType: dd.DueType.OPENING_DUE,
      party: dueParty,
      invoiceID: null,
      invoiceNumber: 'Opening Due',
      currentDueAmount: dueParty.balance?.abs(),
    );
  }
  //-------Party Due Data--------//

  //-------Handle Due Collection--------//
  Future<void> handleDueCollect({
    Widget? loadingWidget,
    required Widget statusWidget,
  }) async {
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

      // Bank Payment
      case 3:
        {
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

    num _paidAmount = 0;
    if (dueInvoice.length > 1) {
      _paidAmount = dueInvoice.fold<num>(0, (p, eV) {
        if (eV == null) return ((selectedParty.value?.balance ?? 0).abs()) + p;
        return p + (eV.currentDueAmount ?? 0);
      });
    } else {
      _paidAmount = num.tryParse(paidAmountController.text.removeComma) ?? 0;
    }

    await Get.showOverlay(
      asyncFunction: () async {
        Map<String, dynamic>? result = await dueListRepo.collectDue(
          isSaleDue: selectedParty.value?.partyType != '1',
          dueInvoice: dueInvoice,
          userID: userInfoRepo.userInfo!.id!,
          partyId: selectedParty.value?.id,
          paidAmount: _paidAmount,
          collectDate: dateController.text.addTimeWithDate(timeController.text),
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
              context: Get.context!,
              message: result["message"]?["message"].toString() ??
                  LangKeys.someThingWentWrong.tr,
            );
          } else {
            await dueListRepo.updateDueList();
            await saleRepo.getSaleList();
            await _updateDependency();

            var _invoiceData = result['message'];

            dInv.DueInvoiceModel _invoiceModel = dInv.DueInvoiceModel.fromJson(
              _invoiceData as Map<String, dynamic>,
            );
            Get.back(closeOverlays: true);
            // Get.offNamed(
            //   '/invoice-print-setting',
            //   arguments: {'invoiceData': _invoiceModel.data},
            // );
          }
        }
      },
      loadingWidget: loadingWidget,
    );
  }
  //-------Handle Due Collection--------//

  //-------Update Dependency--------//
  Future<void> _updateDependency() async {
    if (Get.isRegistered<SalesListController>()) {
      await Future.sync(
        () => Get.find<SalesListController>().pagingController.refresh(),
      );
    } else {
      await Future.sync(
        () => Get.put<SalesListController>(SalesListController())
            .pagingController
            .refresh(),
      );
    }

    if (Get.isRegistered<PurchaseListController>()) {
      await Future.sync(
        () => Get.find<PurchaseListController>().pagingController.refresh(),
      );
    } else {
      await Future.sync(
        () => Get.put<PurchaseListController>(PurchaseListController())
            .pagingController
            .refresh(),
      );
    }

    if (Get.isRegistered<DueListController>()) {
      await Future.sync(
        () => Get.find<DueListController>().getDueList(),
      );
    } else {
      await Future.sync(
        () => Get.put<DueListController>(DueListController()).getDueList(),
      );
    }

    await Future.wait([
      partiesRepo.updatePartiesList(),
    ]);
  }
  //-------Update Dependency--------//

  void _handleUpdatingDueCalculation() {
    // Calculate Invoice Due Amount
    ever(dueInvoice, (callback) {
      final _totalDue = callback.fold<num>(0, (p, eV) {
        if (eV == null) return ((selectedParty.value?.balance ?? 0).abs()) + p;
        return p + (eV.currentDueAmount ?? 0);
      });
      invoiceDueAmount(_totalDue);
    });
  }

  @override
  void onInit() async {
    dateController.text = DateFormat('dd/MM/yyyy').format(DateTime.now());
    timeController.text = DateFormat('hh:mm a').format(DateTime.now());
    _handleUpdatingDueCalculation();

    //------------------Search Debouncer-------------------//
    _debounceWorker = debounce(
      searchKey,
      (callback) async => await getCustomerList(query: callback),
      time: Duration(milliseconds: 300),
    );
    //------------------Search Debouncer-------------------//

    await getApiData().then((_) async {
      selectedPaymentType(paymentTypeRepo.paymentTypes.first);
      getCustomerList();

      await handleSingleCollect();
      update();
    });

    super.onInit();
  }
}
