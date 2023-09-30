import 'package:bidan/app/modules/pemantauan/controllers/pemantauan_list_controller.dart';
import 'package:get/get.dart';

class PemantauanListBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PemantauanListController>(
      () => PemantauanListController(),
    );
  }
}
