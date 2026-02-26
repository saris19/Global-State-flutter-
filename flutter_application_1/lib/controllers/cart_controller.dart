import 'package:get/get.dart';
import '../models/product.dart';

class BorrowedBooksController extends GetxController {
  // Lista reactiva de libros prestados
  var borrowedBooks = <Book>[].obs;

  void borrowBook(Book book) {
    if (!borrowedBooks.contains(book)) {
      borrowedBooks.add(book);
      Get.snackbar(
        "Biblioteca",
        "Has pedido prestado: ${book.title}",
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 1),
      );
    } else {
      Get.snackbar(
        "Aviso",
        "Ya tienes este libro prestado",
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  void returnBook(Book book) {
    borrowedBooks.remove(book);
    Get.snackbar(
      "Biblioteca",
      "Has devuelto: ${book.title}",
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  int get count => borrowedBooks.length;
}
