import 'package:bidan/app/data/db/db_manager.dart';
import 'package:bidan/app/data/models/kehamilan.dart';
import 'package:bidan/app/shared/pref_pasien.dart';
import 'package:get/get.dart';
import 'package:sqflite/sqflite.dart';

class KehamilanListController extends GetxController {
  RxList all = <Kehamilan>[].obs;
  DatabaseManager database = DatabaseManager.instance;

  Future<void> getAll() async {
    Database db = await database.db;
    List<Map<String, dynamic>> data = await db.query("tbl_kehamilan",
        where: 'idPasien=?', whereArgs: [await PrefPasien.readIDPasien()]);

    if (data.isNotEmpty) {
      all(Kehamilan.toJsonList(data));
      all.refresh();
    } else {
      all.clear();
      all.refresh();
    }
  }

  Future delete(int id) async {
    Database db = await database.db;
    await db.delete(
      "tbl_kehamilan",
      where: 'idKehamilan = ?',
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
