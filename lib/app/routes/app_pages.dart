import 'package:bidan/app/modules/kehamilan/bindings/kehamilan_binding.dart';
import 'package:bidan/app/modules/kehamilan/bindings/kehamilan_list_binding.dart';
import 'package:bidan/app/modules/kehamilan/views/kehamilan_list_view.dart';
import 'package:bidan/app/modules/kehamilan/views/kehamilan_view.dart';
import 'package:bidan/app/modules/pasien/bindings/pasien_binding.dart';
import 'package:bidan/app/modules/pasien/bindings/pasien_list_binding.dart';
import 'package:bidan/app/modules/pasien/views/pasien_list_view.dart';
import 'package:bidan/app/modules/pasien/views/pasien_view.dart';
import 'package:get/get.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.HOME;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.PASIEN,
      page: () => PasienView(),
      binding: PasienBinding(),
    ),
    GetPage(
      name: _Paths.PASIENLIST,
      page: () => PasienListView(),
      binding: PasienListBinding(),
    ),
    GetPage(
      name: _Paths.KEHAMILAN,
      page: () => KehamilanView(),
      binding: KehamilanBinding(),
    ),
    GetPage(
      name: _Paths.KEHAMILANLIST,
      page: () => KehamilanListView(),
      binding: KehamilanListBinding(),
    ),
  ];
}
