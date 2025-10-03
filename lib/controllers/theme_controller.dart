import 'package:get/get.dart';
import '../themes.dart';

class ThemeController extends GetxController {
  var isDarkMode = false.obs;

  void toggleTheme() {
    isDarkMode.value = !isDarkMode.value;
    Get.changeTheme(
      isDarkMode.value ? AppThemes.darkTheme : AppThemes.lightTheme,
    );
  }
}
