import 'package:bidan/app/modules/pemantauan/controllers/pemantauan_controller.dart';
import 'package:get/get.dart';

class PemantauanBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PemantauanController>(
      () => PemantauanController(),
    );
  }
}
