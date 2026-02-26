import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/cart_controller.dart';

class CartView extends StatelessWidget {
  CartView({super.key});

  final BorrowedBooksController borrowController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Libros Prestados")),
      body: Obx(() {
        if (borrowController.borrowedBooks.isEmpty) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.library_books, size: 80, color: Colors.grey),
                SizedBox(height: 20),
                Text("No tienes libros prestados actualmente", style: TextStyle(fontSize: 16)),
              ],
            ),
          );
        }
        return ListView.builder(
          itemCount: borrowController.borrowedBooks.length,
          itemBuilder: (context, index) {
            final book = borrowController.borrowedBooks[index];
            return ListTile(
              leading: const Icon(Icons.book, color: Colors.blue),
              title: Text(book.title),
              subtitle: Text(book.author),
              trailing: TextButton(
                onPressed: () => borrowController.returnBook(book),
                child: const Text("Devolver", style: TextStyle(color: Colors.red)),
              ),
            );
          },
        );
      }),
    );
  }
}
