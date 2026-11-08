
import 'package:get/get.dart';
import '../ models/flashcard_model.dart';

class FavoritesController extends GetxController {
  final RxList<FlashcardModel> favoriteCards =
      <FlashcardModel>[].obs;

  bool isFavorite(String id) {
    return favoriteCards.any((card) => card.id == id);
  }

  void addFavorite(FlashcardModel card) {
    if (isFavorite(card.id)) return;

    favoriteCards.add(card);


    Get.snackbar(
      'Added to Favorites',
      'Flashcard saved successfully',
    );
  }

  void removeFavorite(String id) {
    favoriteCards.removeWhere((card) => card.id == id);

    Get.snackbar(
      'Removed',
      'Flashcard removed from favorites',
    );
  }

  void toggleFavorite(FlashcardModel card) {
    if (isFavorite(card.id)) {
      removeFavorite(card.id);
    } else {
      addFavorite(card);
    }
  }

  void clearFavorites() {
    favoriteCards.clear();
  }
}
