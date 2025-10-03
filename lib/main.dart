import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controllers/task_controller.dart';
import 'controllers/theme_controller.dart';
import 'views/home_view.dart';
import 'views/create_view.dart';
import 'views/detail_view.dart';
import 'themes.dart';
import 'data/db_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DBService.init(); // Inicializa SQLite
  Get.put(TaskController());
  Get.put(ThemeController());
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'CouplesCare',
      theme: AppThemes.lightTheme,
      home: const HomeView(),
      routes: {
        '/create': (context) => const CreateView(),
        '/detail': (context) => const DetailView(),
      },
      debugShowCheckedModeBanner: false,
    );
  }
}
