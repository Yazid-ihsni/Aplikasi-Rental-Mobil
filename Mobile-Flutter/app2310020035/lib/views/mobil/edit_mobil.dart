import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/mobil_controller.dart';
import '../../models/mobil.dart';

class EditMobilView extends StatefulWidget {
  final Mobil mobil;

  const EditMobilView({super.key, required this.mobil});

  @override
  _EditMobilViewState createState() => _EditMobilViewState();
}

class _EditMobilViewState extends State<EditMobilView> {
  final MobilController controller = Get.find();
  late TextEditingController noplatController;
  late TextEditingController merkController;
  late TextEditingController warnaController;

  @override
  void initState() {
    super.initState();
    noplatController = TextEditingController(text: widget.mobil.noplatMobil);
    merkController = TextEditingController(text: widget.mobil.merk);
    warnaController = TextEditingController(text: widget.mobil.warna);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Mobil')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: noplatController,
              decoration: const InputDecoration(
                labelText: 'Nomor Plat',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: merkController,
              decoration: const InputDecoration(
                labelText: 'Merk Mobil',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: warnaController,
              decoration: const InputDecoration(
                labelText: 'Warna Mobil',
                border: OutlineInputBorder(),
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

                  final updatedMobil = Mobil(
                    id: widget.mobil.id,
                    noplatMobil: noplatController.text,
                    merk: merkController.text,
                    warna: warnaController.text,
                  );

                  controller.updateMobil(widget.mobil.id!, updatedMobil);
                },
                child: const Text('Update'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
