import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';

import 'app/commons/font_family.dart';
import 'app/routes/app_pages.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Boomora',
      initialRoute: AppPages.INITIAL,
      theme: ThemeData(
        fontFamily: FontFamily.medium,
      ),
      getPages: AppPages.routes,
      builder: EasyLoading.init(),
    );
  }
}
