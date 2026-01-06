import 'package:get/get.dart';

class CounterController extends GetxController {
  var count = 0.obs;

  void increment() {
    count++;
  }

  @override
  void onInit() {
    super.onInit();
    print("Controller Initialized");
  }

  @override
  void onClose() {
    print("Controller Closed");
    super.onClose();
  }
}
