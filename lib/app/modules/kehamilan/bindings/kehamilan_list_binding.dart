import 'package:bidan/app/modules/kehamilan/controllers/kehamilan_list_controller.dart';
import 'package:get/get.dart';

class KehamilanListBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<KehamilanListController>(
      () => KehamilanListController(),
    );
  }
}
