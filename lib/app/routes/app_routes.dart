part of 'app_pages.dart';

abstract class Routes {
  Routes._();
  static const HOME = _Paths.HOME;
  static const PASIEN = _Paths.PASIEN;
  static const PASIENLIST = _Paths.PASIENLIST;
  static const KEHAMILAN = _Paths.KEHAMILAN;
  static const KEHAMILANLIST = _Paths.KEHAMILANLIST;
  static const PEMANTAUAN = _Paths.PEMANTAUAN;
  static const PEMANTAUANLIST = _Paths.PEMANTAUANLIST;
  static const PERSALINAN = _Paths.PERSALINAN;
}

abstract class _Paths {
  _Paths._();
  static const HOME = '/home';
  static const PASIEN = '/pasien';
  static const PASIENLIST = '/pasienlist';
  static const KEHAMILAN = '/kehamilan';
  static const KEHAMILANLIST = '/kehamilanlist';
  static const PEMANTAUAN = '/pemantauan';
  static const PEMANTAUANLIST = '/pemantauanlist';
  static const PERSALINAN = '/persalinan';
}
