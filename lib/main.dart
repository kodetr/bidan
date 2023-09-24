// import 'package:bidan/shared/theme.dart';
// import 'package:bidan/ui/pages/input_formulir_pemantauan_page.dart';
// import 'package:bidan/ui/pages/input_kehamilan_page.dart';
// import 'package:bidan/ui/pages/input_pasien_page.dart';
// import 'package:bidan/ui/pages/menu_page.dart';
// import 'package:bidan/ui/pages/splash_page.dart';
import 'package:bidan/app/routes/app_pages.dart';
import 'package:bidan/app/shared/theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: "App Bidan",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: lightBackgroundColor,
        appBarTheme: AppBarTheme(
          backgroundColor: lightBackgroundColor,
          elevation: 0,
          centerTitle: true,
          iconTheme: IconThemeData(color: blackColor),
          titleTextStyle: blackTextStyle.copyWith(
            fontSize: 20,
            fontWeight: semiBold,
          ),
        ),
      ),
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,

      // return MaterialApp(
      //   debugShowCheckedModeBanner: false,
      //   theme: ThemeData(
      //     scaffoldBackgroundColor: lightBackgroundColor,
      //     appBarTheme: AppBarTheme(
      //       backgroundColor: lightBackgroundColor,
      //       elevation: 0,
      //       centerTitle: true,
      //       iconTheme: IconThemeData(color: blackColor),
      //       titleTextStyle: blackTextStyle.copyWith(
      //         fontSize: 20,
      //         fontWeight: semiBold,
      //       ),
      //     ),
      //   ),

//       routes: {
//         '/': (context) => const InputPasienPage(),
//         // '/': (context) => const SplashPage(),
//         // '/menu': (context) => const MenuPage(),
//         '/input-pasien': (context) => const InputPasienPage(),
//         '/input-kehamilan': (context) => const InputKehamilanPage(),
//         '/input-formulir-pemantauan': (context) =>
//             const InputFormulirPemantauanPage(),
//       },
    );
  }
}
