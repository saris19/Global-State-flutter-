import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/product_controller.dart';
import '../controllers/cart_controller.dart';
import '../widgets/product_card.dart';
import 'cart_view.dart';
import 'favorites_view.dart';

import 'profile_view.dart';

class HomeView extends StatelessWidget {
  HomeView({super.key});

  final LibraryController libraryController = Get.put(LibraryController());
  final BorrowedBooksController borrowController = Get.put(BorrowedBooksController());

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 120.0,
            floating: true,
            pinned: true,
            leading: IconButton(
              icon: const Icon(Icons.person_outline_rounded),
              onPressed: () => Get.to(() => ProfileView()),
            ),
            backgroundColor: theme.colorScheme.surface,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                "Biblioteca Pública",
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.onSurface,
                ),
              ),
              titlePadding: const EdgeInsetsDirectional.only(start: 16, bottom: 16),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.bookmarks_rounded),
                onPressed: () => Get.to(() => FavoritesView()),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 8.0),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.local_library_rounded),
                      onPressed: () => Get.to(() => CartView()),
                    ),
                    Positioned(
                      right: 4,
                      top: 4,
                      child: Obx(() => borrowController.count > 0
                          ? Container(
                              padding: const EdgeInsets.all(4),
                              decoration: const BoxDecoration(
                                color: Colors.red,
                                shape: BoxShape.circle,
                              ),
                              constraints: const BoxConstraints(
                                minWidth: 18,
                                minHeight: 18,
                              ),
                              child: Text(
                                '${borrowController.count}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            )
                          : const SizedBox.shrink()),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: Text(
                "Explora nuestra colección",
                style: theme.textTheme.titleMedium?.copyWith(
                  color: theme.colorScheme.secondary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
          Obx(() {
            if (libraryController.books.isEmpty) {
              return const SliverFillRemaining(
                child: Center(child: CircularProgressIndicator()),
              );
            }
            return SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  return BookCard(book: libraryController.books[index]);
                },
                childCount: libraryController.books.length,
              ),
            );
          }),
          // Espaciado final
          const SliverToBoxAdapter(child: SizedBox(height: 20)),
        ],
      ),
    );
  }
}
