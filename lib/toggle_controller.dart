import 'package:get/get.dart';

class ToggleController extends GetxController {
  
  var isOn = false.obs;

  void toggle() {
    isOn.value = !isOn.value;
  }
}
