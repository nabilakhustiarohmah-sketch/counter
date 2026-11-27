
import 'package:get/get.dart';

class CounterController extends GetxController {

  // Counter untuk versi Obx (Reactive)
  final countObx = 0.obs;

  // Counter untuk versi GetBuilder (Manual)
  int countGetBuilder = 0;

  // =========================
  // VERSI OBX
  // =========================

  void incrementObx() {
    countObx.value++;
    checkSnackbar(countObx.value);
  }

  void decrementObx() {
    if (countObx.value > 0) {
      countObx.value--;
    }
  }

  // =========================
  // VERSI GETBUILDER
  // =========================

  void incrementGetBuilder() {
    countGetBuilder++;
    checkSnackbar(countGetBuilder);

    // Memperbarui UI secara manual
    update();
  }

  void decrementGetBuilder() {
    if (countGetBuilder > 0) {
      countGetBuilder--;
    }

    // Memperbarui UI secara manual
    update();
  }

  // =========================
  // SNACKBAR KELIPATAN 10
  // =========================

  void checkSnackbar(int value) {
    if (value > 0 && value % 10 == 0) {
      Get.snackbar(
        'Selamat!',
        'Kamu berhasil mencapai angka $value!',
        snackPosition: SnackPosition.TOP,
        duration: const Duration(seconds: 2),
      );
    }
  }

  // =========================
  // RESET VERSI OBX
  // =========================

  void resetObx() {
    Get.defaultDialog(
      title: 'Konfirmasi Reset',
      middleText: 'Yakin reset?',
      textCancel: 'Batal',
      textConfirm: 'Ya, Reset',
      onConfirm: () {
        countObx.value = 0;
        Get.back();
      },
    );
  }

  // =========================
  // RESET VERSI GETBUILDER
  // =========================

  void resetGetBuilder() {
    Get.defaultDialog(
      title: 'Konfirmasi Reset',
      middleText: 'Yakin reset?',
      textCancel: 'Batal',
      textConfirm: 'Ya, Reset',
      onConfirm: () {
        countGetBuilder = 0;
        update();
        Get.back();
      },
    );
  }
}
