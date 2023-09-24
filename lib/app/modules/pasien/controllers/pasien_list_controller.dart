import 'package:bidan/app/data/db/db_manager.dart';
import 'package:bidan/app/data/models/pasien.dart';
import 'package:get/get.dart';
import 'package:sqflite/sqflite.dart';

class PasienListController extends GetxController {
  RxList all = <Pasien>[].obs;
  DatabaseManager database = DatabaseManager.instance;

  Future<void> getAll() async {
    Database db = await database.db;
    List<Map<String, dynamic>> data = await db.query("tbl_pasien");

    if (data.isNotEmpty) {
      all(Pasien.toJsonList(data));
      all.refresh();
    } else {
      all.clear();
      all.refresh();
    }
  }

  Future delete(int id) async {
    Database db = await database.db;
    await db.delete(
      "tbl_pasien",
      where: 'nomorRekamMedis = ?',
      whereArgs: [id],
    );
    await getAll();
  }

  Future deleteKehamilanIDpasien(int id) async {
    Database db = await database.db;
    await db.delete(
      "tbl_kehamilan",
      where: 'idPasien = ?',
      whereArgs: [id],
    );
    await getAll();
  }

  @override
  void onInit() {
    getAll();
    super.onInit();
  }
}
