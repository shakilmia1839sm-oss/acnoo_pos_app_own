import 'dart:io';

import 'package:electronics_pos/app/shared_controller/image_picker_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:intl/intl.dart';

import '../../../../../data/business/parties/parties_repo.dart';
import '../../../../../widgets/common_widgets.dart';

class AddPartiesController extends GetxController
    with GetSingleTickerProviderStateMixin {
  final partiesRepo = PartiesRepoSingleton.instance;

  final imagePickerController = Get.put(AcnooImagePickerController());

  Rx<File?> partyNidPassportImage = Rx<File?>(null);

  Future<void> addNidPassportImage({
    bool isCamera = false,
    required Rx<File?> initImage,
  }) async {
    final File? image = isCamera
        ? await imagePickerController.cameraImage()
        : await imagePickerController.galleryImage();

    if (image != null) {
      initImage.value = image;
    }
    update();
  }

  List<String> roles = [
    "Supplier",
    "Dealer",
    "Retailer",
    "Wholesaler",
  ];

  late TabController tabController;
  List<String> tabItems = [
    "Balance",
    "Address",
    "Reference",
  ];

  //Party's Basic Info
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController partyNameController = TextEditingController();
  final TextEditingController partyPhoneNumberController =
      TextEditingController();
  final TextEditingController partyEmailAdressController =
      TextEditingController();

  //Balance Tab
  final GlobalKey<FormState> balanceFormKey = GlobalKey<FormState>();
  final TextEditingController openingBalanceController =
      TextEditingController();
  final TextEditingController creditLimitController = TextEditingController();
  final TextEditingController asOfDateController = TextEditingController();

  //Reference Tab
  final GlobalKey<FormState> referenceFormKey = GlobalKey<FormState>();

  final TextEditingController referenceFullNameController =
      TextEditingController();
  final TextEditingController referencePhoneNumberController =
      TextEditingController();
  final TextEditingController referenceEmailController =
      TextEditingController();
  final TextEditingController referenceAddressController =
      TextEditingController();

  Rx<File?> refNidPassportImage = Rx<File?>(null);

  RxList<PartyReference> partyReferences = <PartyReference>[].obs;
  void clearReferenceFields() {
    referenceFullNameController.clear();
    referencePhoneNumberController.clear();
    referenceEmailController.clear();
    referenceAddressController.clear();
    refNidPassportImage(null);
  }

  void handleAddReference({
    required String fullName,
    required String mobileNumber,
    String? email,
    String? address,
    File? nidPassportImage,
  }) {
    PartyReference reference = PartyReference(
      name: fullName,
      phoneNumber: mobileNumber,
      email: email,
      nidPassport: refNidPassportImage.value,
    );

    if (partyReferences.length < 3) {
      bool alreadyAdded = partyReferences.any(
        (element) =>
            element.phoneNumber == mobileNumber && element.name == fullName,
      );

      if (!alreadyAdded) {
        partyReferences.add(reference);
        clearReferenceFields();
      } else {
        showScaffoldToast(
          context: Get.context!,
          message: 'Reference already added',
        );
      }
    } else {
      showScaffoldToast(
        context: Get.context!,
        message: 'Reference limit reached',
      );
    }
    update();
  }

  //-----------Selected Options------------//
  int? selectedPartyType;
  String? selectedBalanceType = 'Paid';

  Future<void> handleAddParties({Widget? loadingWidget}) async {
    bool hasConnection = await InternetConnectionChecker().hasConnection;

    if (!hasConnection) {
      showScaffoldToast(
        context: Get.context!,
        message: 'No internet connection!',
      );
      return;
    }
    await Get.showOverlay(
      asyncFunction: () async {
        Map<String, dynamic>? result = await partiesRepo.addParty(
          partyName: partyNameController.text,
          partyType: selectedPartyType.toString(),
          partyPhone: partyPhoneNumberController.text,
          openingBalance: openingBalanceController.text,
          nidPassportImage: partyNidPassportImage.value,
        );

        if (result != null) {
          if (result['statusCode'] != 201) {
            showScaffoldToast(
              context: Get.context!,
              message: result['message']!['message'],
            );
          } else {
            await partiesRepo.updatePartiesList().then((value) => Get.back());
          }
        }
      },
      loadingWidget: loadingWidget,
    );
  }

  @override
  void onInit() {
    super.onInit();
    tabController = TabController(length: tabItems.length, vsync: this);
    tabController.addListener(() => update());

    asOfDateController.text = DateFormat('dd MMM yyyy').format(DateTime.now());
  }
}

class PartyReference {
  String name;
  String phoneNumber;
  String? address;
  String? email;
  File? nidPassport;

  PartyReference({
    required this.name,
    required this.phoneNumber,
    this.address,
    this.email,
    this.nidPassport,
  });
}
