import 'dart:convert';
import 'dart:io';

import 'package:electronics_pos/app/modules/quick_access/parties/party_details/controllers/party_details_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:intl/intl.dart';
import 'package:path/path.dart' as path;

import 'package:electronics_pos/app/data/business/parties/parties_model.dart';
import 'package:electronics_pos/app/shared_controller/image_picker_controller.dart';

import '../../../../../../services/api_services/api_const.dart';
import '../../../../../data/business/parties/add_parties_model.dart';
import '../../../../../data/business/parties/parties_repo.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../parties_list/controllers/parties_list_controller.dart';

class AddPartiesController extends GetxController
    with GetSingleTickerProviderStateMixin {
  final partiesRepo = PartiesRepoSingleton.instance;
  final imagePickerController = Get.put(AcnooImagePickerController());

  final apiConf = AcnooAppApi();

  bool isEditMode = false;
  Party? editPartyValue;

  Future<void> checkIfEditMode(bool mode) async {
    if (mode) {
      // If in edit mode, try to get the value associated with the key
      var argumentValue = Get.arguments?["editPartyValue"];

      // Check if the argumentValue is not null and is of type Product
      if (argumentValue != null && argumentValue is Party) {
        editPartyValue = argumentValue;
        partyNameController.text = editPartyValue?.name ?? '';
        selectedPartyType = int.tryParse(editPartyValue!.partyType!);
        partyPhoneNumberController.text = editPartyValue?.phone ?? '';
        openingBalanceController.text =
            editPartyValue?.balanceInfo?.openingBalance ?? '0';
        creditLimitController.text =
            editPartyValue?.creditLimit.toString() ?? '';
        selectedBalanceType =
            editPartyValue?.balanceInfo?.openingBalanceType ?? 'Due';
        asOfDateController.text = DateFormat('yyyy-MM-dd').format(
          editPartyValue?.date ?? DateTime.now(),
        );
        partyAddressController.text = editPartyValue?.address ?? '';
        partyEmailController.text = editPartyValue?.email ?? '';

        editPartyValue?.reference?.map((reference) => print(reference.name));

        if (editPartyValue != null && editPartyValue!.reference!.isNotEmpty) {
          for (var reference in editPartyValue!.reference!) {
            partyReferences.add(
              AddPartyReferenceModel(
                name: reference.name ?? "",
                phone: reference.phone ?? "",
                email: reference.email,
                address: reference.address,
                nidPassImage: reference.nidPassImage,
              ),
            );
          }
        }

        // editPartyValue?.reference?.map(
        //   (ref) => partyReferences.add(
        //     AddPartyReferenceModel(
        //       name: ref.name ?? '',
        //       phone: ref.phone ?? '',
        //       address: ref.address,
        //       email: ref.email,
        //       nidPassImage: ref.nidPassImage,
        //     ),
        //   ),
        // );
      }
    }
  }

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

  //Balance Tab
  final GlobalKey<FormState> balanceFormKey = GlobalKey<FormState>();
  final TextEditingController openingBalanceController =
      TextEditingController();
  final TextEditingController creditLimitController = TextEditingController();
  final TextEditingController asOfDateController = TextEditingController();

  //Address Tab
  final TextEditingController partyAddressController = TextEditingController();
  final TextEditingController partyEmailController = TextEditingController();
  Rx<File?> partyNidPassportImage = Rx<File?>(null);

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

  RxList<AddPartyReferenceModel> partyReferences =
      <AddPartyReferenceModel>[].obs;

  //Handle converting image to base64 string
  Future<String> imageToBase64(File image) async {
    List<int> imageBytes = await image.readAsBytes();
    String base64Image = base64Encode(imageBytes);
    String fileExtension = path.extension(image.path);
    return "data:image/$fileExtension;base64," + base64Image;
  }

  //Handle Adding Reference to post request method
  void handleAddReference({
    required String fullName,
    required String mobileNumber,
    String? email,
    String? address,
    File? nidPassportImage,
  }) async {
    try {
      String? refNidBase64;

      if (nidPassportImage != null) {
        refNidBase64 = await imageToBase64(nidPassportImage);
      }

      AddPartyReferenceModel reference = AddPartyReferenceModel(
        name: fullName,
        phone: mobileNumber,
        email: email,
        address: address,
        nidPassImage: refNidBase64,
      );

      if (partyReferences.length < 3) {
        bool alreadyAdded = partyReferences.any(
          (element) =>
              element.phone == mobileNumber && element.name == fullName,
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
    } catch (e) {
      showScaffoldToast(
        context: Get.context!,
        message: 'Error $e',
      );
    }
    update();
  }

  //Handle clearing fields after adding 1 reference
  void clearReferenceFields() {
    referenceFullNameController.clear();
    referencePhoneNumberController.clear();
    referenceEmailController.clear();
    referenceAddressController.clear();
    refNidPassportImage.value = null;
    update();
  }

  //-----------Selected Options------------//
  int? selectedPartyType;
  String? selectedBalanceType = 'Advance';
  DateTime? selectedAsOfDate;

  handleAddParties({Widget? loadingWidget}) => Get.showOverlay(
        asyncFunction: () async {
          Map<String, dynamic>? result = await partiesRepo.addParty(
            partyName: partyNameController.text,
            partyType: selectedPartyType.toString(),
            partyPhone: partyPhoneNumberController.text,
            openingBalance: openingBalanceController.text,
            openingBalanceType: selectedBalanceType!,
            creditLimit: creditLimitController.text,
            asOfDate: selectedAsOfDate,
            partyAddress: partyAddressController.text,
            partyEmail: partyEmailController.text,
            nidPassportImage: partyNidPassportImage.value != null
                ? await imageToBase64(partyNidPassportImage.value!)
                : null,
            reference: partyReferences,
          );

          if (result != null) {
            if (result['statusCode'] != 201) {
              showScaffoldToast(
                context: Get.context!,
                message: result['message']?['message'],
              );
            } else {
              try {
                var partiesListController = Get.find<PartiesListController>();
                partiesListController.getParties();
              } catch (e) {
                print(e);
              }
              await partiesRepo
                  .updatePartiesList()
                  .then((value) => Get.back(closeOverlays: true));
            }
          }
        },
        loadingWidget: loadingWidget,
      );

  Future<void> handleUpdateParties({Widget? loadingWidget}) async {
    bool hasConnection = await InternetConnectionChecker().hasConnection;

    if (!hasConnection) {
      showScaffoldToast(
        context: Get.context!,
        message: 'No internet connection!',
      );
      return;
    }

    Get.showOverlay(
      asyncFunction: () async {
        Map<String, dynamic>? result = await partiesRepo.updateParty(
          partyID: editPartyValue!.id!,
          partyName: partyNameController.text,
          partyType: selectedPartyType.toString(),
          partyPhone: partyPhoneNumberController.text,
          openingBalance: openingBalanceController.text,
          openingBalanceType: selectedBalanceType!,
          creditLimit: creditLimitController.text,
          asOfDate: selectedAsOfDate,
          partyAddress: partyAddressController.text,
          partyEmail: partyEmailController.text,
          nidPassportImage: partyNidPassportImage.value != null
              ? await imageToBase64(partyNidPassportImage.value!)
              : null,
          reference: partyReferences,
        );

        if (result != null) {
          if (result['statusCode'] != 200) {
            showScaffoldToast(
              context: Get.context!,
              message: result['message'],
            );
          } else {
            List<Reference> allRefs = [];
            partyReferences.forEach((element) {
              Reference ref = Reference(
                name: element.name,
                phone: element.phone,
                email: element.email,
                address: element.address,
                nidPassImage: element.nidPassImage,
              );
              allRefs.add(ref);
            });
            Party party = Party(
              id: editPartyValue!.id,
              name: partyNameController.text,
              partyType: selectedPartyType.toString(),
              phone: partyPhoneNumberController.text,
              openingBalance: openingBalanceController.text,
              openingBalanceType: selectedBalanceType!,
              creditLimit: int.parse(creditLimitController.text),
              date: selectedAsOfDate,
              address: partyAddressController.text,
              email: partyEmailController.text,
              balanceInfo: BalanceInfo(
                openingBalance: openingBalanceController.text,
                openingBalanceType: selectedBalanceType!,
              ),
              nidPassportImage: partyNidPassportImage.value != null
                  ? await imageToBase64(partyNidPassportImage.value!)
                  : null,
              reference: allRefs,
            );

            try {
              var partiesListController = Get.find<PartiesListController>();
              partiesListController.getParties();
            } catch (e) {
              print(e);
            }
            await partiesRepo.updatePartiesList().then((value) async {
              var partyController = Get.find<PartyDetailsController>();
              partyController.getParty(editPartyValue!.id!);
              Get.back(result: party);
            });
            update();
          }
        }
      },
      loadingWidget: loadingWidget,
      opacity: 0.35,
      opacityColor: AcnooAppColors.k02,
    );
  }

  @override
  void onInit() {
    super.onInit();
    tabController = TabController(length: tabItems.length, vsync: this)
      ..addListener(() {
        tabController.index == 0
            ? balanceFormKey.currentState?.validate()
            : null;
      });
    isEditMode = Get.arguments['isEditMode'] ?? false;
    tabController.addListener(() => update());

    asOfDateController.text = DateFormat('yyyy-MM-dd').format(DateTime.now());
  }

  @override
  void onReady() async {
    await checkIfEditMode(isEditMode).then((value) => update());
    super.onReady();
  }
}
