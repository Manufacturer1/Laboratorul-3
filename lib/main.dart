import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:recipee_app/controllers/details_controller.dart';
import 'package:recipee_app/views/widget_tree.dart';
import 'package:recipee_app/controllers/home_controller.dart';

void main() {
  // Initialize controller globally
  Get.put(HomeController());
  Get.put(DetailsPageController());
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        textTheme:
        GoogleFonts.poppinsTextTheme(Theme.of(context).textTheme),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.white,
          brightness: Brightness.light,
        ),
      ),
      home: const WidgetTree(),
    );
  }
}
