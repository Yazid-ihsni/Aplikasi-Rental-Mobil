import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/penyewaan.dart';

class PenyewaanController extends GetxController {
  var penyewaanList = <Penyewaan>[].obs;
  final String apiUrl = 'http://127.0.0.1:8000/api/penyewaan';

  @override
  void onInit() {
    super.onInit();
    print('🚀 PenyewaanController initialized');
    fetchRealData();
  }

  Future<void> fetchRealData() async {
    print('📡 Fetching REAL data from: $apiUrl');

    try {
      final response = await http.get(Uri.parse(apiUrl));
      print('📊 Status Code: ${response.statusCode}');

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        print('📦 Raw API Response: $data');

        // PERBAIKAN: Handle Laravel response format {status: success, data: [...]}
        if (data is Map && data.containsKey('data')) {
          final items = data['data'];

          if (items is List && items.isNotEmpty) {
            penyewaanList.value = items
                .whereType<Map<String, dynamic>>()
                .map((item) => Penyewaan.fromJson(item))
                .toList();

            print('✅ REAL data loaded: ${penyewaanList.length} items');

            // Debug: print semua data
            for (var i = 0; i < penyewaanList.length; i++) {
              final p = penyewaanList[i];
              print(
                '   [$i] ID:${p.id} | Plat:"${p.noplatMobil}" | Sewa:"${p.tanggalSewa}" | Kembali:"${p.tanggalKembali}"',
              );
            }
          } else {
            print('⚠️ WARNING: API returned EMPTY array in "data" key!');
            print('💡 SOLUTION: Add data to penyewaan table in database!');
            penyewaanList.clear();
          }
        } else if (data is List && data.isNotEmpty) {
          // Fallback untuk format langsung array
          penyewaanList.value = data
              .whereType<Map<String, dynamic>>()
              .map((item) => Penyewaan.fromJson(item))
              .toList();
          print(
            '✅ REAL data loaded (direct array): ${penyewaanList.length} items',
          );
        } else {
          print('⚠️ WARNING: API returned unexpected format!');
          print(
            '💡 Expected: {status: "success", data: [...]} or direct array',
          );
          penyewaanList.clear();
        }
      } else {
        print('❌ API Error ${response.statusCode}: ${response.body}');
        Get.snackbar(
          'Error ${response.statusCode}',
          'Gagal mengambil data dari server',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      print('🔥 Connection Error: $e');
      Get.snackbar(
        'Connection Error',
        'Tidak dapat terhubung ke server: $e',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  Future<void> addPenyewaan(Penyewaan penyewaan) async {
    print('➕ Adding: ${penyewaan.noplatMobil}');

    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(penyewaan.toJson()),
      );

      print('📤 POST Response: ${response.statusCode}');
      print('📤 POST Response Body: ${response.body}');

      if (response.statusCode == 201) {
        // Refresh dari database
        await fetchRealData();
        Get.back();
        Get.snackbar(
          'Berhasil',
          'Data tersimpan di database',
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
      } else if (response.statusCode == 422) {
        // Validasi error dari Laravel
        final errorData = json.decode(response.body);
        print('❌ Validation Error: $errorData');

        String errorMessage = 'Validasi gagal';
        if (errorData.containsKey('errors')) {
          final errors = errorData['errors'];
          if (errors is Map && errors.isNotEmpty) {
            errorMessage = errors.values.first[0] ?? 'Validasi gagal';
          }
        }

        Get.snackbar(
          'Validasi Gagal',
          errorMessage,
          backgroundColor: Colors.orange,
          colorText: Colors.white,
        );
      } else {
        Get.snackbar(
          'Error',
          'Gagal simpan: ${response.statusCode}',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      print('❌ Add Error: $e');
      Get.snackbar(
        'Error',
        'Koneksi gagal: $e',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  Future<void> updatePenyewaan(int id, Penyewaan penyewaan) async {
    print('✏️ Updating ID $id: ${penyewaan.toJson()}');

    try {
      final response = await http.put(
        Uri.parse('$apiUrl/$id'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(penyewaan.toJson()),
      );

      print('📤 PUT Response: ${response.statusCode}');
      print('📤 PUT Response Body: ${response.body}');

      if (response.statusCode == 200) {
        // Refresh dari database
        await fetchRealData();
        Get.back();
        Get.snackbar(
          'Berhasil',
          'Data terupdate di database',
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
      } else if (response.statusCode == 422) {
        final errorData = json.decode(response.body);
        print('❌ Validation Error: $errorData');

        Get.snackbar(
          'Validasi Gagal',
          'Data tidak valid',
          backgroundColor: Colors.orange,
          colorText: Colors.white,
        );
      } else {
        Get.snackbar(
          'Error',
          'Gagal update: ${response.statusCode}',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      print('❌ Update Error: $e');
      Get.snackbar(
        'Error',
        'Koneksi gagal: $e',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  Future<void> deletePenyewaan(int id) async {
    print('🗑️ Deleting ID $id');

    try {
      final response = await http.delete(Uri.parse('$apiUrl/$id'));

      print('🗑️ DELETE Response: ${response.statusCode}');

      if (response.statusCode == 200) {
        // Hapus dari list lokal
        penyewaanList.removeWhere((item) => item.id == id);
        Get.snackbar(
          'Berhasil',
          'Data terhapus dari database',
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
      } else {
        Get.snackbar(
          'Error',
          'Gagal hapus: ${response.statusCode}',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      print('❌ Delete Error: $e');
      Get.snackbar(
        'Error',
        'Koneksi gagal: $e',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }
}
