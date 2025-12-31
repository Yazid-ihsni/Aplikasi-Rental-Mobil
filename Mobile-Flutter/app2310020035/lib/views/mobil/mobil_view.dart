import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../../controllers/mobil_controller.dart';
import '../../models/mobil.dart';
import 'tambah_mobil.dart';
import 'edit_mobil.dart';

class MobilView extends StatelessWidget {
  final MobilController controller = Get.put(MobilController());

  MobilView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Data Mobil'),
        centerTitle: true,
        actions: [
          // HANYA TOMBOL PDF DAN REFRESH (TOMBOL LAPORAN DIHAPUS)
          IconButton(
            icon: const Icon(Icons.picture_as_pdf),
            tooltip: 'Cetak PDF',
            onPressed: () => _generatePdfMobil(),
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              controller.fetchRealData();
            },
          ),
        ],
      ),
      body: Obx(() {
        if (controller.mobilList.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.car_repair, size: 50, color: Colors.grey),
                const SizedBox(height: 20),
                const Text(
                  'Tidak ada data mobil',
                  style: TextStyle(fontSize: 18, color: Colors.grey),
                ),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  icon: const Icon(Icons.refresh),
                  label: const Text('Refresh Data'),
                  onPressed: () => controller.fetchRealData(),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          itemCount: controller.mobilList.length,
          itemBuilder: (context, index) {
            final mobil = controller.mobilList[index];
            final plat = mobil.noplatMobil.trim();
            final merk = mobil.merk.trim();
            final warna = mobil.warna.trim();

            String avatarText = '?';
            if (plat.isNotEmpty) {
              avatarText = plat.length >= 2
                  ? plat.substring(0, 2)
                  : plat.substring(0, 1);
            }

            return Card(
              margin: const EdgeInsets.all(10),
              elevation: 3,
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.blue,
                  child: Text(
                    avatarText,
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
                title: Text(
                  merk.isNotEmpty ? merk : '[Merk Kosong]',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Plat: ${plat.isNotEmpty ? plat : '[Plat Kosong]'}'),
                    Text(
                      'Warna: ${warna.isNotEmpty ? warna : '[Warna Kosong]'}',
                    ),
                  ],
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit, color: Colors.blue),
                      onPressed: () {
                        Get.to(() => EditMobilView(mobil: mobil));
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        if (mobil.id != null) {
                          _showDeleteDialog(mobil);
                        }
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.to(() => TambahMobilView());
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showDeleteDialog(Mobil mobil) {
    Get.dialog(
      AlertDialog(
        title: const Text('Konfirmasi Hapus'),
        content: Text('Hapus mobil ${mobil.noplatMobil}?'),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Batal')),
          TextButton(
            onPressed: () {
              controller.deleteMobil(mobil.id!);
              Get.back();
            },
            child: const Text('Hapus', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  // METHOD GENERATE PDF UNTUK MOBIL (FORMAT SAMA DENGAN PENYEWAAN)
  Future<void> _generatePdfMobil() async {
    final data = controller.mobilList;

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
                  'LAPORAN DATA MOBIL',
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
                          'PLAT NOMOR',
                          style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                        ),
                      ),
                      pw.Padding(
                        padding: const pw.EdgeInsets.all(8),
                        child: pw.Text(
                          'MERK',
                          style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                        ),
                      ),
                      pw.Padding(
                        padding: const pw.EdgeInsets.all(8),
                        child: pw.Text(
                          'WARNA',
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
                          child: pw.Text(data[i].merk),
                        ),
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(8),
                          child: pw.Text(data[i].warna),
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
      'Laporan mobil berhasil dicetak (${data.length} data)',
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );
  }
}
