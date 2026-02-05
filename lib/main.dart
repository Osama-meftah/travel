import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:travel/core/constant/appcolors.dart';
import 'package:travel/core/constant/routes.dart';
import 'package:travel/core/serveces.dart';
import 'package:travel/view/screan/HomeBottombar.dart';

void main() async {
  await initial();
  runApp(const TravelCardApp());
}

Future initial() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Get.putAsync<setteng>(() => setteng().init());
}

class TravelCardApp extends StatelessWidget {
  const TravelCardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      locale: const Locale("ar"),
      home: const Home(),
      getPages: routeapp,
      theme: ThemeData(
        // focusColor: Colors.white,
        fontFamily: "Cairo",
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Appcolors.backgroundbutton,
            foregroundColor: Appcolors.forgroundbutton,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        textTheme: TextTheme(
          headlineMedium: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Appcolors.headlineMedium,
          ),
        ),
      ),
    );
  }
}
