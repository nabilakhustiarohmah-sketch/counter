
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/counter_controller.dart';

class CounterObxPage extends StatelessWidget {
  CounterObxPage({super.key});

  // Mengambil controller GetX
  final CounterController controller =
  Get.find<CounterController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter - GetX Obx'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            const Text(
              'Nilai Counter',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 20),

            // Obx mengamati perubahan nilai secara otomatis
            Obx(
                  () => Text(
                '${controller.countObx.value}',
                style: const TextStyle(
                  fontSize: 65,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
            ),

            const SizedBox(height: 30),

            // Tombol tambah dan kurang
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                ElevatedButton(
                  onPressed: controller.decrementObx,
                  child: const Icon(Icons.remove),
                ),

                const SizedBox(width: 20),

                ElevatedButton(
                  onPressed: controller.incrementObx,
                  child: const Icon(Icons.add),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Tombol reset dengan dialog konfirmasi
            ElevatedButton(
              onPressed: controller.resetObx,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: const Text('Reset'),
            ),

            const SizedBox(height: 25),

            const Text(
              'Menggunakan State Management GetX Obx',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
