import 'dart:convert';

import 'package:get/get_rx/get_rx.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:http/http.dart' as http;

class WatchesController extends GetxController {
  var watches = [].obs;
  var isLoading = true.obs;
  var errorMessage = ''.obs; 

  @override
void onInit() {
  super.onInit();
  getWatches();
} 

   Future<void> getWatches() async{
    final response = await http.get(Uri.parse("http://localhost/aurelia_api/getwatches.php"));
    if (response.statusCode == 200) {
     isLoading.value = false;
  var  responseData = json.decode(response.body);
  var watchesData = responseData['data']; // Assuming the response contains a JSON array of watches
  watches.value = watchesData;


    } else {
      errorMessage.value = "Failed to load watches";
      isLoading.value = false;

    }
    print("done");
  }
}