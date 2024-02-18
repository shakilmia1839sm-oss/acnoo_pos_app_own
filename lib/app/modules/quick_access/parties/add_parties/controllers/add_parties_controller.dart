import 'dart:io';

import 'package:bootstrap_icons/bootstrap_icons.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../../../services/api_services/api_const.dart';
import '../../../../../data/business/parties/add_parties_model.dart';
import '../../../../../data/business/parties/parties_model.dart';
import '../../../../../data/business/parties/parties_repo.dart';
import '../../../../../shared_controller/image_picker_controller.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../parties_list/controllers/parties_list_controller.dart';
import '../../party_details/controllers/party_details_controller.dart';

class AddPartiesController extends GetxController
    with GetSingleTickerProviderStateMixin {
  final partiesRepo = PartiesRepoSingleton.instance;
  final imagePickerController = Get.put(AcnooImagePickerController());

  final apiConf = AcnooAppApi();

  bool isEditMode = false;
  Party? editPartyValue;

  // bool isAllRefFieldsEmpty() {
  //   return referenceFullNameController.text.isEmpty &&
  //       referenceEmailController.text.isEmpty &&
  //       referencePhoneNumberController.text.isEmpty &&
  //       referenceAddressController.text.isEmpty;
  // }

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

        if (editPartyValue?.date != null) {
          asOfDateController.text = DateFormat('dd/MM/yyyy').format(
            editPartyValue!.date!,
          );
        }

        partyAddressController.text = editPartyValue?.address ?? '';
        partyEmailController.text = editPartyValue?.email ?? '';

        if (editPartyValue != null && editPartyValue!.reference!.isNotEmpty) {
          for (int i = 0; i < editPartyValue!.reference!.length; i++) {
            partyForms.add(partForms());
            referenceFullNameController.value[i].text =
                editPartyValue!.reference![i].name ?? "";
            referencePhoneNumberController.value[i].text =
                editPartyValue!.reference![i].phone ?? "";
            referenceEmailController.value[i].text =
                editPartyValue!.reference![i].email ?? "";
            referenceAddressController.value[i].text =
                editPartyValue!.reference![i].address ?? "";
          }
        }

        editPartyValue?.reference?.map(
          (ref) => partyReferences.add(
            AddPartyReferenceModel(
              name: ref.name ?? '',
              phone: ref.phone ?? '',
              address: ref.address,
              email: ref.email,
              nidPassImage: ref.nidPassImage,
            ),
          ),
        );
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
  var referenceFullNameController = <TextEditingController>[].obs;
  var referencePhoneNumberController = <TextEditingController>[].obs;
  var referenceEmailController = <TextEditingController>[].obs;
  var referenceAddressController = <TextEditingController>[].obs;
  Rx<File?> refNidPassportImage = Rx<File?>(null);

  RxList<AddPartyReferenceModel> partyReferences =
      <AddPartyReferenceModel>[].obs;

  RxList<Widget> partyForms = <Widget>[].obs;

  Widget partForms() {
    final TextEditingController referenceFullName = TextEditingController();
    final TextEditingController referencePhoneNumber = TextEditingController();
    final TextEditingController referenceEmail = TextEditingController();
    final TextEditingController referenceAddress = TextEditingController();
    referenceFullNameController.add(referenceFullName);
    referencePhoneNumberController.add(referencePhoneNumber);
    referenceEmailController.add(referenceEmail);
    referenceAddressController.add(referenceAddress);
    return Column(
      children: [
        TextFormField(
          controller: referenceFullName,
          keyboardType: TextInputType.name,
          decoration: InputDecoration(
            labelText: 'Full Name*',
            hintText: 'Enter full name',
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return "Please enter full name";
            }
            return null;
          },
        ),
        RSizedBox(height: 20),
        TextFormField(
          controller: referencePhoneNumber,
          keyboardType: TextInputType.phone,
          decoration: InputDecoration(
            labelText: 'Mobile Number*',
            hintText: 'Enter mobile number',
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return "Please enter mobile number";
            }
            return null;
          },
        ),
        RSizedBox(height: 20),
        TextFormField(
          controller: referenceEmail,
          keyboardType: TextInputType.emailAddress,
          decoration: InputDecoration(
            labelText: 'Email',
            hintText: 'Enter email',
          ),
        ),
        RSizedBox(height: 20),
        TextFormField(
          controller: referenceAddress,
          keyboardType: TextInputType.streetAddress,
          decoration: InputDecoration(
            labelText: 'Address',
            hintText: 'Enter address',
          ),
        ),
        RSizedBox(height: 20),
        Text(
          'NID/ Passport*',
          style: AcnooTextStyle.kSubtitleText
              .copyWith(fontSize: 14.spMax, fontWeight: FontWeight.w500),
        ),
        RSizedBox(height: 8),
        DottedBorder(
          color: AcnooAppColors.k03,
          radius: Radius.circular(4),
          dashPattern: [5, 5, 5],
          borderType: BorderType.RRect,
          child: AspectRatio(
            aspectRatio: 322 / 204,
            child: Container(
              // height: 120.h,
              // width: 366.w,
              padding: REdgeInsets.all(38),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                image: refNidPassportImage.value != null
                    ? DecorationImage(
                        fit: BoxFit.fitWidth,
                        image: FileImage(
                          refNidPassportImage.value!,
                        ),
                      )
                    : editRefModel.value?.nidPassImage != null
                        ? DecorationImage(
                            image: NetworkImage(
                              apiConf.imageBaseUrl +
                                  'storage/' +
                                  editRefModel.value!.nidPassImage!,
                            ),
                            fit: BoxFit.fitWidth,
                          )
                        : null,
              ),
              child: InkWell(
                onTap: () => showDialog(
                  context: Get.context!,
                  builder: (context) => AcnooImagePickerPopup(
                    galleryImage: () => addNidPassportImage(
                      initImage: refNidPassportImage,
                    ),
                    cameraImage: () => addNidPassportImage(
                      initImage: refNidPassportImage,
                      isCamera: true,
                    ),
                  ),
                ),
                child: Container(
                  height: 44.h,
                  width: 44.h,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AcnooAppColors.kPrimary,
                  ),
                  child: Icon(
                    BootstrapIcons.camera,
                    size: 20.spMax,
                    color: AcnooAppColors.kWhite,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  //Handle Adding Reference to post request method
  void handleAddReference() async {
    try {
      // Create a new reference model
      for (int i = 0; i < partyForms.length; i++) {
        partyReferences.value.add(AddPartyReferenceModel(
          id: partyReferences.length,
          name: referenceFullNameController.value[i].text,
          phone: referencePhoneNumberController.value[i].text,
          email: referenceEmailController.value[i].text,
          address: referenceAddressController.value[i].text,
          imageFile: refNidPassportImage.value,
        ));
      }
    } catch (e) {
      showScaffoldToast(
        context: Get.context!,
        message: 'Error $e',
      );
    } finally {
      // Ensure that the UI is updated after any operation
      update();
    }
  }

  void handleEditingReference({
    required String fullName,
    required String mobileNumber,
    String? email,
    String? address,
    File? nidPassportImage,
  }) {
    AddPartyReferenceModel _reference = AddPartyReferenceModel(
      id: editRefModel.value?.id,
      name: fullName,
      phone: mobileNumber,
      email: email,
      address: address,
      imageFile: nidPassportImage,
      nidPassImage:
          nidPassportImage != null ? null : editRefModel.value?.nidPassImage,
      editing: false,
    );

    try {
      int _index = partyReferences.indexWhere(
        (element) => _reference.id == element.id,
      );
      partyReferences[_index] = _reference;
    } catch (e) {
      print('Error $e');
    } finally {
      clearReferenceFields();
      update();
    }
  }

  void handleDeleteReference(int refID) {
    partyReferences.removeWhere((element) => element.id == refID);
    update();
  }

  //Handle clearing fields after adding 1 reference
  void clearReferenceFields() {
    referenceFullNameController.clear();
    referencePhoneNumberController.clear();
    referenceEmailController.clear();
    referenceAddressController.clear();
    refNidPassportImage.value = null;
    editRefModel.value = null;
    update();
  }

  Rx<AddPartyReferenceModel?> editRefModel = Rx<AddPartyReferenceModel?>(null);
  // //Set reference fields
  // void setReferenceFields(int refID) {
  //   refNidPassportImage.value = null;
  //
  //   AddPartyReferenceModel? _referenceModel =
  //       partyReferences.firstWhere((element) => element.id == refID);
  //   try {
  //     for (var ref in partyReferences) {
  //       if (!(ref.id == refID)) ref.editing = false;
  //       break;
  //     }
  //     editRefModel.value = _referenceModel;
  //   } catch (e) {
  //     print(e);
  //   } finally {
  //     referenceFullNameController.text = editRefModel.value?.name ?? '';
  //     referencePhoneNumberController.text = editRefModel.value?.phone ?? '';
  //     referenceEmailController.text = editRefModel.value?.email ?? '';
  //     referenceAddressController.text = editRefModel.value?.address ?? '';
  //     refNidPassportImage(_referenceModel.imageFile);
  //     _referenceModel.editing = true;
  //
  //     print(editRefModel.value?.nidPassImage);
  //     update();
  //   }
  // }

  //-----------Selected Options------------//
  int? selectedPartyType;
  String? selectedBalanceType = 'Advance';
  DateTime? selectedAsOfDate;

  void handleAddParties({Widget? loadingWidget}) async {
    handleAddReference();
    Get.showOverlay(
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
              ? partyNidPassportImage.value
              : null,
          reference: partyReferences,
        );

        if (result != null) {
          if (result['statusCode'] != 201) {
            showScaffoldToast(
              context: Get.context!,
              message: result['message']?['message']?.toString() ??
                  'Something went wrong, please try again',
            );
          } else {
            _updateDependency();

            await partiesRepo
                .updatePartiesList()
                .then((value) => Get.back(closeOverlays: true));
          }
        }
      },
      loadingWidget: loadingWidget,
    );
  }

  void handleUpdateParties({Widget? loadingWidget}) => Get.showOverlay(
        asyncFunction: () async {
          handleAddReference();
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
                ? partyNidPassportImage.value
                : null,
            reference: partyReferences.value,
          );

          if (result != null) {
            if (result['statusCode'] != 200) {
              showScaffoldToast(
                context: Get.context!,
                message: result['message']?['message']?.toString() ??
                    'Something went wrong, please try again',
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

                // TODO: [@devprinxe] fix this
                // nidPassportImage: partyNidPassportImage.value != null
                //     ? await partyNidPassportImage.value
                //     : null,
                reference: allRefs,
              );

              _updateDependency();
              await partiesRepo.updatePartiesList().then((value) async {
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

  //-------Update Dependency--------//
  PartyDetailsController? _partyDetailsController;
  PartiesListController? _partiesListController;
  void _findDepency() {
    if (Get.isRegistered<PartyDetailsController>()) {
      _partyDetailsController = Get.find<PartyDetailsController>();
    } else {
      _partyDetailsController =
          Get.put<PartyDetailsController>(PartyDetailsController());
    }
    if (Get.isRegistered<PartiesListController>()) {
      _partiesListController = Get.find<PartiesListController>();
    } else {
      _partiesListController =
          Get.put<PartiesListController>(PartiesListController());
    }
  }

  void _updateDependency() {
    _findDepency();
    if (_partyDetailsController != null) {
      // TODO: Add Party Update
    }
    if (_partiesListController != null) {
      _partiesListController!.getParties();
    }
  }
  //-------Update Dependency--------//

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

    asOfDateController.text = DateFormat('dd/MM/yyyy').format(DateTime.now());
  }

  @override
  void onReady() async {
    await checkIfEditMode(isEditMode).then((value) => update());
    super.onReady();
  }
}
