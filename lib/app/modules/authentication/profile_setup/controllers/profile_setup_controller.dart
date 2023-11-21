import "dart:convert";
import "dart:io";

import "package:electronics_pos/app/widgets/common_widgets.dart";
import "package:flutter/material.dart";
import "package:get/get.dart";
import "package:get_storage/get_storage.dart";
import "package:http/http.dart" as http;
import "package:internet_connection_checker/internet_connection_checker.dart";

import "../../../../../services/api_services/api_const.dart";
import "../../../../data/business/business_categories.dart";
import "../../../../shared_controller/image_picker_controller.dart";

class ProfileSetupController extends GetxController {
  final GetStorage box = GetStorage();
  final imagePickerController = Get.put(AcnooImagePickerController());

  Rx<File?> profileImage = Rx<File?>(null);
  Future<void> pickProfileImage(bool isCamera) async {
    final File? image = isCamera
        ? await imagePickerController.cameraImage()
        : await imagePickerController.galleryImage();

    if (image != null) {
      profileImage.value = image;
    }
    update();
  }

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController businessNameController = TextEditingController();
  final TextEditingController businessPhoneNumberController =
      TextEditingController();
  final TextEditingController businessAddressController =
      TextEditingController();
  final TextEditingController businessOpeningBalanceController =
      TextEditingController();

  Future<String> getJWT() async => await box.read("jwt");
  final apiConf = AcnooAppApi();

  //Category List
  List<BusinessCategory> categoryList = [];
  int? selectedCategoryId;
  Future<void> fetchBusinessCategories(String token) async {
    try {
      http.Response response = await http.get(
        Uri.parse(apiConf.baseUrl + "/business-categories"),
        // headers: {"Authorization": "Bearer $token"},
      );

      if (response.statusCode == 200) {
        var responseData = jsonDecode(response.body);
        categoryList =
            BusinessCategories.fromJson(responseData).data.businessCategories;

        update();
      }
    } on http.ClientException catch (e) {
      print(e);
    }
  }

  Future<Map<String, dynamic>?> handleProfileUpdate({
    required String token,
    required String fullName,
    required int businessCategoryID,
    required String businessName,
    required String phoneNumber,
    required String companyAddress,
    required String lang,
    required double openingBalance,
  }) async {
    http.MultipartRequest request = http.MultipartRequest(
      "POST",
      Uri.parse(apiConf.baseUrl + apiConf.profileUpdate),
    );

    // Add fields to the request
    request.fields["name"] = fullName;
    request.fields["business_category_id"] = businessCategoryID.toString();
    request.fields["business_name"] = businessName;
    request.fields["phone"] = phoneNumber;
    request.fields["balance"] = openingBalance.toString();
    request.fields["lang"] = lang;
    request.fields["business_address"] = companyAddress;

    // Add image to the request if available
    if (profileImage.value != null) {
      request.files.add(
        await http.MultipartFile.fromPath(
          "image",
          File(profileImage.value!.path).path,
        ),
      );
    }

    // Set authorization header
    request.headers.addAll(
      {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    try {
      var response = await http.Response.fromStream(await request.send());

      return {
        "statusCode": response.statusCode,
        "message": jsonDecode(response.body),
      };
    } on http.ClientException catch (e) {
      return {
        "statusCode": -1,
        "message": e.message,
      };
    }
  }

  RxString selectedLanguage = RxString("");
  List<String> languages = [
    "Bangla",
    "English",
    "Spanish",
    "French",
    "German",
    "Italian",
    "Chinese",
    "Japanese",
    "Arabic",
    "Russian",
    "Portuguese"
  ];

  Future<void> handleSubmit({Widget? loadingWidget}) async {
    bool hasConnection = await InternetConnectionChecker().hasConnection;
    if (formKey.currentState!.validate()) {
      if (hasConnection) {
        String token = await getJWT(); // Get the token first

        Map<String, dynamic>? result = await Get.showOverlay(
          asyncFunction: () async {
            return await handleProfileUpdate(
              token: token,
              fullName: fullNameController.text,
              businessCategoryID: selectedCategoryId!,
              businessName: businessNameController.text,
              phoneNumber: businessPhoneNumberController.text,
              companyAddress: businessAddressController.text,
              lang: selectedLanguage.value,
              openingBalance: double.parse(
                businessOpeningBalanceController.text.isEmpty
                    ? "0"
                    : businessOpeningBalanceController.text,
              ),
            );
          },
          loadingWidget: loadingWidget,
        );
        if (result != null) {
          int statusCode = result['statusCode'];
          if (statusCode == 426) {
            await box.write('isProfileCompleted', true);
            Get.offAllNamed('/congratulation');
          } else {
            showScaffoldToast(
              context: Get.context!,
              message: result['message']['message'],
            );
          }
        }
      }
    }
  }

  @override
  void onInit() async {
    selectedLanguage.value = languages[1];
    getJWT().then((token) async => await fetchBusinessCategories(token));
    super.onInit();
  }
}
