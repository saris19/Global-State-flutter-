import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/favorites_controller.dart';
import '../widgets/product_card.dart';

class FavoritesView extends StatelessWidget {
  FavoritesView({super.key});

  final FavoritesController favController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Lista de Lectura")),
      body: Obx(() {
        if (favController.favoriteItems.isEmpty) {
          return const Center(child: Text("No has guardado libros en tu lista"));
        }
        return ListView.builder(
          itemCount: favController.favoriteItems.length,
          itemBuilder: (context, index) {
            return BookCard(book: favController.favoriteItems[index]);
          },
        );
      }),
    );
  }
}
