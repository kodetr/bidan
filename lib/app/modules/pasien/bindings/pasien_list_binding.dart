import 'package:bidan/app/modules/pasien/controllers/pasien_list_controller.dart';
import 'package:get/get.dart';

class PasienListBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PasienListController>(
      () => PasienListController(),
    );
  }
}
