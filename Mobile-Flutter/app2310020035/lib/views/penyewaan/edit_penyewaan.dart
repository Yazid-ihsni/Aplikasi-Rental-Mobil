import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../controllers/penyewaan_controller.dart';
import '../../controllers/mobil_controller.dart';
import '../../models/penyewaan.dart';

class EditPenyewaanView extends StatefulWidget {
  final Penyewaan penyewaan;

  const EditPenyewaanView({super.key, required this.penyewaan});

  @override
  _EditPenyewaanViewState createState() => _EditPenyewaanViewState();
}

class _EditPenyewaanViewState extends State<EditPenyewaanView> {
  final PenyewaanController controller = Get.find();
  final MobilController mobilController = Get.find();

  late TextEditingController noplatController;
  late TextEditingController tanggalSewaController;
  late TextEditingController tanggalKembaliController;

  @override
  void initState() {
    super.initState();
    noplatController = TextEditingController(
      text: widget.penyewaan.noplatMobil,
    );
    tanggalSewaController = TextEditingController(
      text: widget.penyewaan.tanggalSewa,
    );
    tanggalKembaliController = TextEditingController(
      text: widget.penyewaan.tanggalKembali,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Penyewaan')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Dropdown for noplat mobil
            Obx(() {
              return DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: 'Pilih Mobil',
                  border: OutlineInputBorder(),
                ),
                value: noplatController.text,
                items: mobilController.mobilList.map((mobil) {
                  return DropdownMenuItem<String>(
                    value: mobil.noplatMobil,
                    child: Text('${mobil.noplatMobil} - ${mobil.merk}'),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    noplatController.text = value!;
                  });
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

                  final updatedPenyewaan = Penyewaan(
                    id: widget.penyewaan.id,
                    noplatMobil: noplatController.text,
                    tanggalSewa: tanggalSewaController.text,
                    tanggalKembali: tanggalKembaliController.text,
                  );

                  controller.updatePenyewaan(
                    widget.penyewaan.id!,
                    updatedPenyewaan,
                  );
                },
                child: const Text('Update Penyewaan'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
