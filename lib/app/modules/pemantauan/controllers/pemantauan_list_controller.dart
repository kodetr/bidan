import 'package:bidan/app/data/db/db_manager.dart';
import 'package:bidan/app/data/models/formulir_pemantauan.dart';
import 'package:bidan/app/data/models/pasien.dart';
import 'package:bidan/app/modules/pasien/controllers/pasien_list_controller.dart';
import 'package:bidan/app/shared/pref_pasien.dart';
import 'package:get/get.dart';
import 'package:sqflite/sqflite.dart';

class PemantauanListController extends GetxController {
  final PasienListController pasienListC = Get.find();

  RxList all = <FormulirPemantauan>[].obs;
  DatabaseManager database = DatabaseManager.instance;

  Future<void> getAll() async {
    Database db = await database.db;
    List<Map<String, dynamic>> data = await db.query("tbl_form_pemantauan",
        where: 'idPasien=?', whereArgs: [await PrefPasien.readIDPasien()]);

    if (data.isNotEmpty) {
      all(FormulirPemantauan.toJsonList(data));
      all.refresh();
    } else {
      all.clear();
      all.refresh();
    }
  }

  Future delete(int id) async {
    Database db = await database.db;
    await db.delete(
      "tbl_form_pemantauan",
      where: 'idPemantauan = ?',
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
