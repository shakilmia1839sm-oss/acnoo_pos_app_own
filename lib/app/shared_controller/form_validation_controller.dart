import 'package:get/get.dart';

class AcnooFormController extends GetxController {
  final validator = CoolAppValidation();

  RxBool obscureText = true.obs;
  RxBool obscureText2 = true.obs;

  void toggleObscure(RxBool value) {
    value.value = !value.value;
  }
}

class CoolAppValidation {
  String? validateUsername(String? value) {
    if (value == null || value.isEmpty) {
      return 'Username is required';
    }

    if (value.contains(' ')) {
      return 'Username cannot contain spaces';
    }

    final usernameRegex = RegExp(r'^[a-zA-Z0-9_]+$');
    if (!usernameRegex.hasMatch(value)) {
      return 'Special characters not allowed';
    }

    return null;
  }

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

  String? validatePassword(String? value, {bool isRegistrationForm = false}) {
    if (value == null || value.isEmpty) {
      return 'Please enter a password';
    }

    if (isRegistrationForm) {
      if (value.length < 6) {
        return 'Password must be at least 6 characters long';
      }
      // if (!value.contains(RegExp(r'[A-Z]'))) {
      //   return 'Password must contain at least one uppercase letter';
      // }
      // if (!value.contains(RegExp(r'[0-9]'))) {
      //   return 'Password must contain at least one numeric character';
      // }
      // if (!value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
      //   return 'Password must contain at least one special character';
      // }
    }

    return null;
  }

  String? validateConfirmPassword(String? value, String? password) {
    if (value == null || value.isEmpty) {
      return 'Confirm password is required';
    }
    if (value != password) {
      return 'Passwords do not match';
    }
    return null;
  }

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
