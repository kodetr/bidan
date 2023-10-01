import 'package:bidan/app/data/db/db_manager.dart';
import 'package:bidan/app/data/models/pasien.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:sqflite/sqflite.dart';

class PasienListController extends GetxController {
  DatabaseManager database = DatabaseManager.instance;
  // RxList all = <Pasien>[].obs;
  RxList searchResults = <Pasien>[].obs;
  final searchControl = TextEditingController();

  // Future<void> getAll() async {
  //   Database db = await database.db;
  //   List<Map<String, dynamic>> data = await db.query("tbl_pasien");

  //   if (data.isNotEmpty) {
  //     all(Pasien.toJsonList(data));
  //     all.refresh();
  //   } else {
  //     all.clear();
  //     all.refresh();
  //   }
  // }

  Future delete(int id) async {
    Database db = await database.db;
    await db.delete(
      "tbl_pasien",
      where: 'nomorRekamMedis = ?',
      whereArgs: [id],
    );
    await searchItems('');
  }

  Future deleteKehamilanIDpasien(int id) async {
    Database db = await database.db;
    await db.delete(
      "tbl_kehamilan",
      where: 'idPasien = ?',
      whereArgs: [id],
    );
    await searchItems('');
  }

  Future<void> searchItems(String query) async {
    final Database db = await database.db;
    List<Map<String, dynamic>> maps = await db.query(
      'tbl_pasien',
      where: "namaIbu LIKE ? OR noHPNoWa LIKE ?",
      whereArgs: ['%$query%', '%$query%'],
    );

    List<Map<String, dynamic>> mapsAll = await db.query("tbl_pasien");

    if (mapsAll.isNotEmpty) {
      if (query.isEmpty) {
        searchResults(Pasien.toJsonList(mapsAll));
        searchResults.refresh();
      } else {
        searchResults(Pasien.toJsonList(maps));
        searchResults.refresh();
      }
    } else {
      searchResults.clear();
      searchResults.refresh();
    }
  }

  @override
  void onInit() {
    searchItems('');
    super.onInit();
  }
}
