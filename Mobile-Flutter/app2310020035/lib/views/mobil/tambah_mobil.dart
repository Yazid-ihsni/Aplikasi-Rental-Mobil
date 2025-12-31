import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/mobil_controller.dart';
import '../../models/mobil.dart';

class TambahMobilView extends StatelessWidget {
  final MobilController controller = Get.find();
  final TextEditingController noplatController = TextEditingController();
  final TextEditingController merkController = TextEditingController();
  final TextEditingController warnaController = TextEditingController();

  TambahMobilView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Mobil')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: noplatController,
              decoration: const InputDecoration(
                labelText: 'Nomor Plat',
                border: OutlineInputBorder(),
                hintText: 'Contoh: B 1234 ABC',
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: merkController,
              decoration: const InputDecoration(
                labelText: 'Merk Mobil',
                border: OutlineInputBorder(),
                hintText: 'Contoh: Toyota Avanza',
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: warnaController,
              decoration: const InputDecoration(
                labelText: 'Warna Mobil',
                border: OutlineInputBorder(),
                hintText: 'Contoh: Hitam',
              ),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  if (noplatController.text.isEmpty ||
                      merkController.text.isEmpty ||
                      warnaController.text.isEmpty) {
                    Get.snackbar(
                      'Peringatan',
                      'Semua field harus diisi',
                      backgroundColor: Colors.orange,
                    );
                    return;
                  }

                  final mobil = Mobil(
                    noplatMobil: noplatController.text,
                    merk: merkController.text,
                    warna: warnaController.text,
                  );

                  controller.addMobil(mobil);
                },
                child: const Text('Simpan'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
