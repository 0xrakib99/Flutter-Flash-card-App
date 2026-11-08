
import 'package:get/get.dart';

class BottomNavController extends GetxController {
  final RxInt selectedIndex = 0.obs;

  static const int totalScreens = 5;

  void changeTab(int index) {
    if (index < 0 || index >= totalScreens) {
      selectedIndex.value = 0;
      return;
    }

    selectedIndex.value = index;
  }
}



