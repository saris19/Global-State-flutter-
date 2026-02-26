import 'package:get/get.dart';
import '../views/home_view.dart';
import '../views/login_view.dart';

class AuthController extends GetxController {
  // Estado reactivo del usuario
  var isLoggedIn = false.obs;
  var userEmail = "".obs;

  void login(String email, String password) {
    // Aceptamos cualquier usuario y contraseña que no estén vacíos
    if (email.trim().isNotEmpty && password.trim().isNotEmpty) {
      isLoggedIn.value = true;
      userEmail.value = email;
      Get.offAll(() => HomeView()); // Navegación global sin retorno
      Get.snackbar(
        "Bienvenido",
        "Sesión iniciada como $email",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Get.theme.colorScheme.primaryContainer,
        colorText: Get.theme.colorScheme.onPrimaryContainer,
      );
    } else {
      Get.snackbar(
        "Campos vacíos",
        "Por favor, ingresa un correo y una contraseña.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Get.theme.colorScheme.errorContainer,
        colorText: Get.theme.colorScheme.onErrorContainer,
      );
    }
  }

  void logout() {
    isLoggedIn.value = false;
    userEmail.value = "";
    Get.offAll(() => LoginView());
  }
}
