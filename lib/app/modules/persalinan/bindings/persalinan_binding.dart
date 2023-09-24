import 'package:bidan/app/modules/persalinan/controllers/persalinan_controller.dart';
import 'package:get/get.dart';

class PersalinanBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PersalinanController>(
      () => PersalinanController(),
    );
  }
}
