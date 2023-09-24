import 'package:bidan/app/data/db/db_manager.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class PemantauanController extends GetxController {
  DatabaseManager database = DatabaseManager.instance;

  RxBool isLoading = false.obs;

  @override
  void onInit() {
    loadData();
    super.onInit();
  }

  Future<void> loadData() async {}

  add(BuildContext context) async {}

  clear() {}
}
