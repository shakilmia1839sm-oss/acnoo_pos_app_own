import 'package:electronics_pos/app/data/customer_demo.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../../../widgets/common_widgets.dart';

class SendSmsController extends GetxController {
  final GetStorage box = GetStorage();
  RxBool isIDVerified = RxBool(false);

  final TextEditingController phoneController = TextEditingController();
  final RxList<AcnooDemoCustomer> customerList =
      AcnooDemoCustomerList.demoCustomers.obs;

  RxInt writtenChar = 0.obs;
  RxInt smsLeft = 5.obs;

  List<String> tabTitle = ['Customer', 'Supplier', 'Dealer', 'Employee'];
  RxList<AcnooDemoCustomer> selectedContact = <AcnooDemoCustomer>[].obs;

  void addFromTextField(BuildContext context) {
    if (phoneController.text.isNotEmpty) {
      AcnooDemoCustomer contact = AcnooDemoCustomer(
        fullName: '',
        role: '',
        phoneNumber: phoneController.text,
      );
      bool alreadyExists = selectedContact.indexWhere(
              (element) => element.phoneNumber == contact.phoneNumber) !=
          -1;

      if (alreadyExists) {
        showScaffoldToast(
            context: context, message: 'Phone number already exists');
      } else {
        selectedContact.insert(0, contact);
        phoneController.clear();
      }
    } else {
      showScaffoldToast(
          context: context, message: 'Phone number cannot be empty');
    }
  }

  void selectContact(AcnooDemoCustomer contact) {
    if (selectedContact.contains(contact)) {
      selectedContact.remove(contact);
    } else {
      selectedContact.add(contact);
    }
  }

  @override
  void onInit() async {
    super.onInit();

    isIDVerified.value = await box.read('isIDVerified');
    print(isIDVerified.value);
  }
}
