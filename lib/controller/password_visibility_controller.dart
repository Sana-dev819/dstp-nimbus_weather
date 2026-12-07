import 'package:get/get.dart';

class PasswordVisibilityController extends GetxController {
  //bool isPasswordVisible = false; manually

  RxBool isPasswordVisible = false.obs; //reactive
  void PasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }
}
