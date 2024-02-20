import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../../../services/api_services/api_const.dart';
import '../../../../../data/business/parties/parties_repo.dart';
import '../../../../../shared_controller/image_picker_controller.dart';

class AddPartiesController extends GetxController
    with GetSingleTickerProviderStateMixin {
  //--------------------Dependencies--------------------//
  final imagePickerController = Get.put(AcnooImagePickerController());
  final partiesRepo = PartiesRepoSingleton.instance;
  final apiConf = AcnooAppApi();
  //--------------------Dependencies--------------------//

  //--------------------Form Field Props--------------------//
  late final tabController = TabController(length: 3, vsync: this);
  // Required Fields
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late final partyNameController = TextEditingController();
  int? selectedPartyType = null;
  late final partyPhoneController = TextEditingController();

  //--Tab Index--//
  int tabIndex = 0;

  // Balance Fields
  late final openingBalanceController = TextEditingController();
  late final creditLimitController = TextEditingController();
  String? selectedBalanceType = 'Advance';
  late final asOfDateController = TextEditingController();

  // Address Fields
  late final partyAddressController = TextEditingController();
  late final partyEmailController = TextEditingController();
  File? partyNidImage;

  // Reference Fields
  GlobalKey<FormState> refFormKey = GlobalKey<FormState>();
  late final referenceFullNameController = TextEditingController();
  late final referencePhoneNumberController = TextEditingController();
  late final referenceEmailAddressController = TextEditingController();
  late final referenceAddressController = TextEditingController();
  File? referenceNidImage;

  List<ReferenceModel?> partyReferences = <ReferenceModel?>[];

  ReferenceModel? referenceEditModel;
  String? handlePartyReference({
    bool isUpdating = false,
    required String referenceName,
    required String referencePhone,
    String? referenceEmail,
    String? referenceAddress,
    File? nidImage,
  }) {
    if (isUpdating) {
      if (referenceEditModel == null) return 'Invalid party reference data';

      int _index = partyReferences.indexWhere(
        (element) => element?.id == referenceEditModel?.id,
      );

      partyReferences[_index] = referenceEditModel?.copyWith(
        name: referenceName,
        phone: referencePhone,
        email: referenceEmail,
        address: referenceAddress,
        isInEdit: false,
        nidPassImage: nidImage,
      );
      _clearRefFields();
    } else {
      var _currentRef = ReferenceModel(
        id: partyReferences.length,
        name: referenceName,
        phone: referencePhone,
        email: referenceEmail,
        address: referenceAddress,
        isInEdit: false,
        nidPassImage: nidImage,
      );
      bool _alreadyAdded = partyReferences.any(
        (element) => element?.name == _currentRef.name,
      );

      if (_alreadyAdded) {
        return 'Reference already added';
      } else {
        partyReferences.add(_currentRef);
      }
      _clearRefFields();
    }
    return null;
  }

  void _clearRefFields() {
    referenceFullNameController.clear();
    referencePhoneNumberController.clear();
    referenceEmailAddressController.clear();
    referenceAddressController.clear();
    referenceNidImage = null;
    refFormKey.currentState?.reset();
  }

  //--------------------Form Field Props--------------------//

  @override
  void onInit() {
    asOfDateController.text = DateFormat('dd/MM/yyyy').format(DateTime.now());
    super.onInit();
  }

  //--------Helper Functions--------//
  Future<File?> addNidPassportImage({
    bool isCamera = false,
    required File? initImage,
  }) async {
    final File? _pickedImage = isCamera
        ? await imagePickerController.cameraImage()
        : await imagePickerController.galleryImage();

    return _pickedImage;
  }
  //--------Helper Functions--------//
}

class ReferenceModel {
  int id;
  bool isInEdit;
  String? name;
  String? phone;
  String? email;
  String? address;
  File? nidPassImage;

  ReferenceModel({
    required this.id,
    this.isInEdit = false,
    this.name,
    this.phone,
    this.email,
    this.address,
    this.nidPassImage,
  });

  ReferenceModel copyWith({
    int? id,
    bool? isInEdit,
    String? name,
    String? phone,
    String? email,
    String? address,
    File? nidPassImage,
  }) {
    return ReferenceModel(
      id: id ?? this.id,
      isInEdit: isInEdit ?? this.isInEdit,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      address: address ?? this.address,
      nidPassImage: nidPassImage ?? this.nidPassImage,
    );
  }
}
