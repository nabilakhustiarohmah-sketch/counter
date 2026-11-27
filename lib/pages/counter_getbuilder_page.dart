
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/counter_controller.dart';

class CounterGetBuilderPage extends StatelessWidget {
  CounterGetBuilderPage({super.key});

  // Mengambil controller GetX
  final CounterController controller =
  Get.find<CounterController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter - GetBuilder'),
        centerTitle: true,
        backgroundColor: Colors.green,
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

            // GetBuilder memperbarui UI melalui update()
            GetBuilder<CounterController>(
              builder: (controller) {
                return Text(
                  '${controller.countGetBuilder}',
                  style: const TextStyle(
                    fontSize: 65,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                );
              },
            ),

            const SizedBox(height: 30),

            // Tombol tambah dan kurang
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                ElevatedButton(
                  onPressed: controller.decrementGetBuilder,
                  child: const Icon(Icons.remove),
                ),

                const SizedBox(width: 20),

                ElevatedButton(
                  onPressed: controller.incrementGetBuilder,
                  child: const Icon(Icons.add),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Tombol reset
            ElevatedButton(
              onPressed: controller.resetGetBuilder,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: const Text('Reset'),
            ),

            const SizedBox(height: 25),

            const Text(
              'Menggunakan State Management GetBuilder',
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
