import 'package:get/get.dart';
import '../models/product.dart';

class FavoritesController extends GetxController {
  // Lista reactiva de libros favoritos
  var favoriteItems = <Book>[].obs;

  void toggleFavorite(Book book) {
    if (favoriteItems.contains(book)) {
      favoriteItems.remove(book);
      Get.snackbar(
        "Favoritos",
        "${book.title} eliminado de favoritos",
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 1),
      );
    } else {
      favoriteItems.add(book);
      Get.snackbar(
        "Favoritos",
        "${book.title} añadido a favoritos",
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 1),
      );
    }
  }

  bool isFavorite(Book book) {
    return favoriteItems.contains(book);
  }
}
