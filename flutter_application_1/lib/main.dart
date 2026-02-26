import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'views/login_view.dart';
import 'controllers/favorites_controller.dart';
import 'controllers/auth_controller.dart';

void main() {
  Get.put(FavoritesController());
  Get.put(AuthController()); // Inyectamos el controlador de autenticación
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Biblioteca GetX',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6750A4),
          primary: const Color(0xFF6750A4),
          secondary: const Color(0xFF625B71),
          surface: Colors.white,
        ),
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.transparent,
          foregroundColor: Color(0xFF1C1B1F),
        ),
        // Eliminamos cardTheme para evitar conflictos de tipos en esta versión de Flutter
      ),
      home: LoginView(), // Cambiamos la pantalla inicial a Login
    );
  }
}
