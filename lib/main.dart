import 'package:flutter/material.dart';
import 'package:ttg/lag/translation.dart';
import 'start_page.dart';
import 'package:get/get.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      translations: AppTranslation(),
      locale: Locale('en'),
      fallbackLocale: Locale('en'),
      home: StartPage(),
    );
  }
}
