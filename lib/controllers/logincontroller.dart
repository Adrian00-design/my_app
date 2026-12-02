import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Logincontroller extends GetxController {
  var username = ''.obs;

  String readUsername() {
    return username.value;
  }

  void saveUsername(TextEditingController controller) {
    username.value = controller.text;
  }
}