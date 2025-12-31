import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/mobil.dart';

class MobilController extends GetxController {
  var mobilList = <Mobil>[].obs;
  final String apiUrl = 'http://127.0.0.1:8000/api/mobil';

  @override
  void onInit() {
    super.onInit();
    print('🚀 MobilController initialized');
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

        if (data is List && data.isNotEmpty) {
          mobilList.value = data.map((item) => Mobil.fromJson(item)).toList();
          print('✅ REAL data loaded: ${mobilList.length} items');

          // Debug: print semua data
          for (var i = 0; i < mobilList.length; i++) {
            final m = mobilList[i];
            print(
              '   [$i] ID:${m.id} | Plat:"${m.noplatMobil}" | Merk:"${m.merk}" | Warna:"${m.warna}"',
            );
          }
        } else {
          print('⚠️ WARNING: API returned EMPTY array!');
          print('💡 SOLUTION: Add data to MySQL database first!');
          mobilList.clear();
        }
      } else {
        print('❌ API Error ${response.statusCode}: ${response.body}');
      }
    } catch (e) {
      print('🔥 Connection Error: $e');
    }
  }

  Future<void> addMobil(Mobil mobil) async {
    print('➕ Adding: ${mobil.noplatMobil}');

    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(mobil.toJson()),
      );

      print('📤 POST Response: ${response.statusCode}');

      if (response.statusCode == 201) {
        // Refresh dari database
        await fetchRealData();
        Get.back();
        Get.snackbar('Berhasil', 'Data tersimpan di database');
      } else {
        Get.snackbar('Error', 'Gagal simpan: ${response.statusCode}');
      }
    } catch (e) {
      print('❌ Add Error: $e');
      Get.snackbar('Error', 'Koneksi gagal: $e');
    }
  }

  Future<void> updateMobil(int id, Mobil mobil) async {
    print('✏️ Updating ID $id: ${mobil.toJson()}');

    try {
      final response = await http.put(
        Uri.parse('$apiUrl/$id'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(mobil.toJson()),
      );

      print('📤 PUT Response: ${response.statusCode}');

      if (response.statusCode == 200) {
        // Refresh dari database
        await fetchRealData();
        Get.back();
        Get.snackbar('Berhasil', 'Data terupdate di database');
      } else {
        Get.snackbar('Error', 'Gagal update: ${response.statusCode}');
      }
    } catch (e) {
      print('❌ Update Error: $e');
      Get.snackbar('Error', 'Koneksi gagal: $e');
    }
  }

  Future<void> deleteMobil(int id) async {
    print('🗑️ Deleting ID $id');

    try {
      final response = await http.delete(Uri.parse('$apiUrl/$id'));

      if (response.statusCode == 204) {
        // Refresh dari database
        await fetchRealData();
        Get.snackbar('Berhasil', 'Data terhapus dari database');
      } else {
        Get.snackbar('Error', 'Gagal hapus: ${response.statusCode}');
      }
    } catch (e) {
      print('❌ Delete Error: $e');
      Get.snackbar('Error', 'Koneksi gagal: $e');
    }
  }
}
