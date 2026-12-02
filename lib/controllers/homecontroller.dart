import 'package:get/get.dart';

class Homecontroller extends GetxController {
  var selectedindex = 0.obs;

  void setselected(int index) {
    selectedindex.value = index;
  }
}