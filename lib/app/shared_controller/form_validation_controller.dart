import 'package:get/get.dart';

class AcnooFormController extends GetxController {
  final validator = AcnooValidation();

  RxBool obscureText = true.obs;
  void toggleObscure() {
    obscureText.value = !obscureText.value;
  }
}

//For All kind of form validation
class AcnooValidation {
  //Email validation
  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    final emailRegex = RegExp(r'^[\w-]+(\.[\w-]+)*@([\w-]+\.)+[a-zA-Z]{2,}$');
    if (!emailRegex.hasMatch(value)) {
      return 'Invalid email address';
    }
    final dotIndex = value.lastIndexOf('.');
    if (dotIndex == -1 || dotIndex == value.length - 1) {
      return 'Invalid email address';
    }
    return null;
  }

  //Password Validation
  String? validatePassword(String? value, {bool isRegistrationForm = false}) {
    if (value == null || value.isEmpty) {
      return 'Please enter a password';
    }

    if (isRegistrationForm) {
      // Password validation for registration form
      if (value.length < 6) {
        return 'Password must be at least 6 characters long';
      }
      if (!value.contains(RegExp(r'[A-Z]'))) {
        return 'Password must contain at least one uppercase letter';
      }
      if (!value.contains(RegExp(r'[0-9]'))) {
        return 'Password must contain at least one numeric character';
      }
      if (!value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
        return 'Password must contain at least one special character';
      }
    }

    return null; // Password is valid
  }

  //Confirm Password Validation
  String? validateConfirmPassword(String? value, String? password) {
    if (value == null || value.isEmpty) {
      return 'Confirm password is required';
    }
    if (value != password) {
      return 'Passwords do not match';
    }
    return null;
  }

  //Name Validator
  String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Name is required';
    }
    final names = value.split(' ');
    if (names.length < 2) {
      return 'First name and last name are required';
    }
    return null;
  }
}
