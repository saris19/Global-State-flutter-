import 'package:get/get.dart';
import '../models/product.dart';

class LibraryController extends GetxController {
  // Lista global de libros en la biblioteca
  var books = <Book>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadBooks();
  }

  void loadBooks() {
    books.assignAll([
      Book(
        id: 1,
        title: "Cien años de soledad",
        author: "Gabriel García Márquez",
        description: "Una obra maestra del realismo mágico.",
      ),
      Book(
        id: 2,
        title: "El Quijote",
        author: "Miguel de Cervantes",
        description: "El caballero de la triste figura.",
      ),
      Book(
        id: 3,
        title: "Flutter para Expertos",
        author: "Desarrollador Senior",
        description: "Guía completa para dominar Flutter y GetX.",
      ),
      Book(
        id: 4,
        title: "1984",
        author: "George Orwell",
        description: "Una distopía sobre el control y el Gran Hermano.",
      ),
    ]);
  }
}
