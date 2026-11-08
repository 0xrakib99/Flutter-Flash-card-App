import 'package:get/get.dart';

class ProgressController extends GetxController {
  final RxInt studied = 0.obs;
  final RxInt total = 0.obs;

  void updateProgress(int studiedCards, int totalCards) {
    studied.value = studiedCards;
    total.value = totalCards;
  }
}
