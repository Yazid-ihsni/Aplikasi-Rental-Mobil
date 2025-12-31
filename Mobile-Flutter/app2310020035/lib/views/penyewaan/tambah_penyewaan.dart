import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../controllers/penyewaan_controller.dart';
import '../../controllers/mobil_controller.dart';
import '../../models/penyewaan.dart';

class TambahPenyewaanView extends StatelessWidget {
  final PenyewaanController penyewaanController = Get.find();
  final MobilController mobilController = Get.find();

  final TextEditingController noplatController = TextEditingController();
  final TextEditingController tanggalSewaController = TextEditingController();
  final TextEditingController tanggalKembaliController =
      TextEditingController();

  TambahPenyewaanView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Penyewaan')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Dropdown Pilih Mobil
            Obx(() {
              return DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: 'Pilih Mobil',
                  border: OutlineInputBorder(),
                ),
                value: noplatController.text.isEmpty
                    ? null
                    : noplatController.text,
                items: mobilController.mobilList.map((mobil) {
                  return DropdownMenuItem<String>(
                    value: mobil.noplatMobil,
                    child: Text('${mobil.noplatMobil} - ${mobil.merk}'),
                  );
                }).toList(),
                onChanged: (value) {
                  noplatController.text = value!;
                },
              );
            }),

            const SizedBox(height: 20),

            // Tanggal Sewa
            TextField(
              controller: tanggalSewaController,
              readOnly: true,
              decoration: InputDecoration(
                labelText: 'Tanggal Sewa',
                border: const OutlineInputBorder(),
                hintText: 'Format: YYYY-MM-DD',
                suffixIcon: IconButton(
                  icon: const Icon(Icons.calendar_today),
                  onPressed: () async {
                    final DateTime? picked = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime.now(),
                      lastDate: DateTime(2100),
                    );
                    if (picked != null) {
                      tanggalSewaController.text = DateFormat(
                        'yyyy-MM-dd',
                      ).format(picked);
                    }
                  },
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Tanggal Kembali
            TextField(
              controller: tanggalKembaliController,
              readOnly: true,
              decoration: InputDecoration(
                labelText: 'Tanggal Kembali',
                border: const OutlineInputBorder(),
                hintText: 'Format: YYYY-MM-DD',
                suffixIcon: IconButton(
                  icon: const Icon(Icons.calendar_today),
                  onPressed: () async {
                    final DateTime? picked = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime.now(),
                      lastDate: DateTime(2100),
                    );
                    if (picked != null) {
                      tanggalKembaliController.text = DateFormat(
                        'yyyy-MM-dd',
                      ).format(picked);
                    }
                  },
                ),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  if (noplatController.text.isEmpty ||
                      tanggalSewaController.text.isEmpty ||
                      tanggalKembaliController.text.isEmpty) {
                    Get.snackbar(
                      'Peringatan',
                      'Semua field harus diisi',
                      backgroundColor: Colors.orange,
                    );
                    return;
                  }

                  final penyewaan = Penyewaan(
                    noplatMobil: noplatController.text,
                    tanggalSewa: tanggalSewaController.text,
                    tanggalKembali: tanggalKembaliController.text,
                  );

                  penyewaanController.addPenyewaan(penyewaan);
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
