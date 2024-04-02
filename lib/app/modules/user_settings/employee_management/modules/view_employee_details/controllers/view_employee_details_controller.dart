import 'package:get/get.dart';

import '../../../../../../widgets/constants.dart'as cur;

class ViewEmployeeDetailsController extends GetxController {
  Map<String, String> employeeDetails = {
    "Full Name": "Kristin Watson",
    "Phone Number": "01671920058",
    "Email Address": "info@gmail.com",
    "Birth Date": "05 Jan 2020",
    "Joining Date": "25 July 2023",
    "Designation": "Sales man",
    "Basic Salary": "${cur.AcnooUtils.businessCurrency}5,000.00",
  };
}
