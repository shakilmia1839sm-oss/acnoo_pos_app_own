import 'dart:io';

import 'package:electronics_pos/services/language/lang_keys.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../../../core/helpers/extensions.dart';
import '../../../../../../services/api_services/api_const.dart';
import '../../../../../data/business/business_settings/business_settings_repo.dart';
import '../../../../../data/business/parties/add_parties_model.dart';
import '../../../../../data/business/parties/parties_model.dart' as pm;
import '../../../../../data/business/parties/parties_repo.dart';
import '../../../../../shared_controller/image_picker_controller.dart';
import '../../../../../widgets/constants.dart' show AcnooUtils;

class AddPartiesController extends GetxController
    with GetSingleTickerProviderStateMixin {
  //--------------------Dependencies--------------------//
  final imagePickerController = Get.put(AcnooImagePickerController());
  final partiesRepo = PartiesRepoSingleton.instance;
  final apiConf = AcnooAppApi();
  //--------------------Dependencies--------------------//

  //--------------------Drawer Settings--------------------//
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  final businessSettings = Get.find<BusinessSettingsRepository>();
  Map<String, Map<String, bool>> drawerSettings = {};
  Future<void> handleSavingSettings({
    required bool isOpened,
    Function(String error)? onError,
  }) async {
    if (!isOpened) {
      try {
        String? _savedSettings = await businessSettings.updateBusinessSettings(
          settingsType: ABSettingsType.PARTY,
          settings: drawerSettings,
        );

        if (_savedSettings != null) {
          await onError?.call(_savedSettings);
        }
      } catch (error) {
        await onError?.call(
          'An unexpected error occurred while saving settings.',
        );
      }
    }
  }
  //--------------------Drawer Settings--------------------//

  //--------------------Set Edit Mode--------------------//
  bool isEditMode = false;
  pm.Party? editPartyValue;
  Future<void> handleEditMode(bool mode) async {
    if (!mode) return;

    var _data = Get.arguments?['editPartyValue'] as pm.Party?;
    if (_data == null) return;

    partyNameController.text = _data.name ?? '';
    selectedPartyType = int.tryParse(_data.partyType ?? '');
    partyPhoneController.text = _data.phone ?? '';
    openingBalanceController.text =
        (num.tryParse(_data.balanceInfo?.openingBalance?.trim() ?? '0') ?? 0)
            .addCommaSeparator;
    selectedBalanceType = _data.balanceInfo?.openingBalanceType ?? 'Advance';
    creditLimitController.text = _data.creditLimit?.addCommaSeparator ?? '';
    asOfDateController.text =
        _data.date != null ? DateFormat('dd/MM/yyyy').format(_data.date!) : '';

    partyAddressController.text = _data.address ?? '';
    partyEmailController.text = _data.email ?? '';

    _data.reference?.forEach((element) {
      final _ref = AddPartyReferenceModel(
        id: partyReferences.length + 1,
        editing: false,
        name: element.name ?? '',
        phone: element.phone ?? '',
        address: element.address,
        email: element.email,
        nidPassImage: element.nidPassImage,
      );
      partyReferences.add(_ref);
    });

    editPartyValue = _data;
  }

  //--------------------Set Edit Mode--------------------//

  //--------------------Form Field Props--------------------//
  late final tabController = TabController(length: 3, vsync: this);
  // Required Fields
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late final partyNameController = TextEditingController();
  int? selectedPartyType;
  late final partyPhoneController = TextEditingController();

  //--Tab Index--//
  int tabIndex = 0;

  // Balance Fields
  late final openingBalanceController = TextEditingController();
  late final creditLimitController = TextEditingController();
  String? selectedBalanceType = LangKeys.advance.tr;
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

  List<AddPartyReferenceModel?> partyReferences = <AddPartyReferenceModel?>[];

  String? handlePartyReference({
    required String refName,
    required String refPhone,
    String? refEmail,
    String? refAddress,
    File? refNidImage,
  }) {
    AddPartyReferenceModel _currentRef = AddPartyReferenceModel(
      id: partyReferences.length + 1,
      name: refName,
      phone: refPhone,
      email: refEmail,
      address: refAddress,
      imageFile: refNidImage,
    );

    if (partyReferences.length >= 3) {
      return 'Max number of reference added';
    }

    bool _alreadyAdded = partyReferences.any(
      (element) => element?.phone == refPhone && element?.name == refName,
    );

    if (_alreadyAdded) {
      return 'This reference already added';
    }

    partyReferences.add(_currentRef);
    _clearRefFields();
    update();
    return null;
  }

  void _clearRefFields() {
    referenceFullNameController.clear();
    referencePhoneNumberController.clear();
    referenceEmailAddressController.clear();
    referenceAddressController.clear();
    referenceNidImage = null;
    update();
  }

  AddPartyReferenceModel? referenceEditModel;

  void setRefEditFields(int? refID) {
    if (refID == null) return;

    partyReferences.forEach(
      (element) => element?.id == refID
          ? element?.editing = true
          : element?.editing = false,
    );

    referenceEditModel = partyReferences.firstWhereOrNull(
      (element) => element?.id == refID,
    );

    if (referenceEditModel == null) return;

    referenceFullNameController.text = referenceEditModel?.name ?? '';
    referencePhoneNumberController.text = referenceEditModel?.phone ?? '';
    referenceEmailAddressController.text = referenceEditModel?.email ?? '';
    referenceAddressController.text = referenceEditModel?.address ?? '';
    referenceNidImage = referenceEditModel?.imageFile;
    referenceEditModel?.editing = true;
    update();
  }

  String? handleEditPartyReference({
    required String refName,
    required String refPhone,
    String? refEmail,
    String? refAddress,
    File? refNidImage,
  }) {
    var _editRef = referenceEditModel?.copyWith(
      name: refName,
      phone: refPhone,
      email: refEmail,
      address: refAddress,
      imageFile: refNidImage ?? referenceEditModel?.imageFile,
      nidPassImage: referenceEditModel?.nidPassImage,
      editing: false,
    );

    int _index = partyReferences.indexWhere(
      (element) => element?.id == _editRef?.id,
    );

    partyReferences[_index] = _editRef;
    referenceEditModel = null;
    _clearRefFields();
    update();
    return null;
  }
  //--------------------Form Field Props--------------------//

  //--------------------API Functions--------------------//
  Future<String?> handleAddingParty({Widget? loadingWidget}) => Get.showOverlay(
        asyncFunction: () async {
          Map<String, dynamic>? _result = await partiesRepo.addParty(
            partyName: partyNameController.text,
            partyType: selectedPartyType.toString(),
            partyPhone: partyPhoneController.text,
            openingBalance: openingBalanceController.text.removeComma,
            openingBalanceType: selectedBalanceType!,
            asOfDate: DateTime.tryParse(asOfDateController.text),
            creditLimit: creditLimitController.text.removeComma,
            nidPassportImage: await AcnooUtils.imageToBase64(partyNidImage),
            partyAddress: partyAddressController.text,
            partyEmail: partyEmailController.text,
            reference: partyReferences,
          );
          if (_result == null) return 'Something went wrong, please try again';

          int _statusCode = _result['statusCode'];
          if (_statusCode != 201) {
            return _result['message']?['message']?.toString();
          }

          await partiesRepo.updatePartiesList();

          return null;
        },
        loadingWidget: loadingWidget,
      );

  Future<String?> handleUpdatingParty({Widget? loadingWidget}) =>
      Get.showOverlay(
        asyncFunction: () async {
          Map<String, dynamic>? _result = await partiesRepo.updateParty(
            partyId: editPartyValue!.id!,
            partyName: partyNameController.text,
            partyType: selectedPartyType.toString(),
            partyPhone: partyPhoneController.text,
            openingBalance: openingBalanceController.text.removeComma,
            openingBalanceType: selectedBalanceType!,
            asOfDate: DateTime.tryParse(asOfDateController.text),
            creditLimit: creditLimitController.text.removeComma,
            nidPassportImage: await AcnooUtils.imageToBase64(partyNidImage),
            partyAddress: partyAddressController.text,
            partyEmail: partyEmailController.text,
            reference: partyReferences,
          );
          if (_result == null) return 'Something went wrong, please try again';

          int _statusCode = _result['statusCode'];
          if (_statusCode != 200) {
            return _result['message']?['message']?.toString();
          }
          await partiesRepo.updatePartiesList();
          return null;
        },
        loadingWidget: loadingWidget,
      );
  //--------------------API Functions--------------------//

  @override
  void onInit() async {
    isEditMode = Get.arguments?['isEditMode'];
    await handleEditMode(isEditMode).then((_) => update());
    if (!isEditMode) {
      asOfDateController.text = DateFormat('dd/MM/yyyy').format(DateTime.now());
    }

    businessSettings.cloudSettings?.partySettings
        ?.toJson()
        .forEach((key, value) {
      Map<String, Map<String, bool>> _temp = {};
      _temp[key] = {};
      value.forEach((innerKey, innerValue) {
        if (innerValue is bool) {
          _temp[key]![innerKey] = innerValue;
        }
      });
      drawerSettings.addAll(_temp);
    });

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
