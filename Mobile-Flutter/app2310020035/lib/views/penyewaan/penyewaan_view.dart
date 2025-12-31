import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../../controllers/penyewaan_controller.dart';
import '../../models/penyewaan.dart';
import 'tambah_penyewaan.dart';
import 'edit_penyewaan.dart';

class PenyewaanView extends StatelessWidget {
  final PenyewaanController controller = Get.put(PenyewaanController());

  PenyewaanView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Data Penyewaan'),
        centerTitle: true,
        actions: [
          // HANYA TOMBOL PDF DAN REFRESH
          IconButton(
            icon: const Icon(Icons.picture_as_pdf),
            tooltip: 'Cetak PDF',
            onPressed: () => _generatePdfPenyewaan(),
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => controller.fetchRealData(),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.penyewaanList.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.car_rental, size: 50, color: Colors.grey),
                const SizedBox(height: 20),
                const Text(
                  'Tidak ada data penyewaan',
                  style: TextStyle(fontSize: 18, color: Colors.grey),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          itemCount: controller.penyewaanList.length,
          itemBuilder: (context, index) {
            final penyewaan = controller.penyewaanList[index];
            return Card(
              margin: const EdgeInsets.all(10),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.blue,
                  child: Text(
                    penyewaan.noplatMobil.isNotEmpty &&
                            penyewaan.noplatMobil.length >= 2
                        ? penyewaan.noplatMobil.substring(0, 2)
                        : '??',
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
                title: Text(
                  penyewaan.noplatMobil,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  '${penyewaan.tanggalSewa} - ${penyewaan.tanggalKembali}',
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit, color: Colors.blue),
                      onPressed: () =>
                          Get.to(() => EditPenyewaanView(penyewaan: penyewaan)),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => _showDeleteDialog(penyewaan),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.to(() => TambahPenyewaanView()),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showDeleteDialog(Penyewaan penyewaan) {
    Get.dialog(
      AlertDialog(
        title: const Text('Konfirmasi Hapus'),
        content: Text('Hapus penyewaan ${penyewaan.noplatMobil}?'),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Batal')),
          TextButton(
            onPressed: () {
              if (penyewaan.id != null) {
                controller.deletePenyewaan(penyewaan.id!);
              }
              Get.back();
            },
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }

  // METHOD GENERATE PDF UNTUK PENYEWAAN (FORMAT SAMA DENGAN MOBIL)
  Future<void> _generatePdfPenyewaan() async {
    final data = controller.penyewaanList;

    if (data.isEmpty) {
      Get.snackbar(
        'Info',
        'Tidak ada data untuk dicetak',
        backgroundColor: Colors.orange,
      );
      return;
    }

    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              // HEADER
              pw.Center(
                child: pw.Text(
                  'LAPORAN DATA PENYEWAAN',
                  style: pw.TextStyle(
                    fontSize: 24,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
              ),
              pw.SizedBox(height: 10),
              pw.Text(
                'Tanggal Cetak: ${DateTime.now().toString().split(' ')[0]}',
                style: pw.TextStyle(fontSize: 12),
              ),
              pw.Text(
                'Total Data: ${data.length}',
                style: pw.TextStyle(fontSize: 12),
              ),
              pw.Divider(thickness: 2),
              pw.SizedBox(height: 20),

              // TABLE HEADER
              pw.Table(
                border: pw.TableBorder.all(),
                columnWidths: {
                  0: const pw.FlexColumnWidth(1),
                  1: const pw.FlexColumnWidth(2),
                  2: const pw.FlexColumnWidth(2),
                  3: const pw.FlexColumnWidth(2),
                },
                children: [
                  pw.TableRow(
                    children: [
                      pw.Padding(
                        padding: const pw.EdgeInsets.all(8),
                        child: pw.Text(
                          'NO',
                          style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                        ),
                      ),
                      pw.Padding(
                        padding: const pw.EdgeInsets.all(8),
                        child: pw.Text(
                          'PLAT MOBIL',
                          style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                        ),
                      ),
                      pw.Padding(
                        padding: const pw.EdgeInsets.all(8),
                        child: pw.Text(
                          'TANGGAL SEWA',
                          style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                        ),
                      ),
                      pw.Padding(
                        padding: const pw.EdgeInsets.all(8),
                        child: pw.Text(
                          'TANGGAL KEMBALI',
                          style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  // TABLE DATA
                  for (var i = 0; i < data.length; i++)
                    pw.TableRow(
                      children: [
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(8),
                          child: pw.Text('${i + 1}'),
                        ),
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(8),
                          child: pw.Text(data[i].noplatMobil),
                        ),
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(8),
                          child: pw.Text(data[i].tanggalSewa),
                        ),
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(8),
                          child: pw.Text(data[i].tanggalKembali),
                        ),
                      ],
                    ),
                ],
              ),
            ],
          );
        },
      ),
    );

    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => pdf.save(),
    );

    Get.snackbar(
      '✅ PDF Berhasil',
      'Laporan penyewaan berhasil dicetak (${data.length} data)',
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );
  }
}
