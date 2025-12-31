class Penyewaan {
  final int? id;
  final String noplatMobil;
  final String tanggalSewa;
  final String tanggalKembali;

  Penyewaan({
    this.id,
    required this.noplatMobil,
    required this.tanggalSewa,
    required this.tanggalKembali,
  });

  factory Penyewaan.fromJson(Map<String, dynamic> json) {
    print('🔍 Creating Penyewaan from JSON: $json');

    // Handle different JSON structures
    Map<String, dynamic> data;

    if (json.containsKey('data') && json['data'] != null) {
      if (json['data'] is Map<String, dynamic>) {
        data = json['data'];
      } else if (json['data'] is Map) {
        data = Map<String, dynamic>.from(json['data']);
      } else {
        data = {};
      }
    } else {
      data = json;
    }

    // Extract with null safety
    final id = data['id'];
    final noplat = data['noplat_mobil']?.toString().trim() ?? '';
    final tglSewa = data['tanggal_sewa']?.toString().trim() ?? '';
    final tglKembali = data['tanggal_kembali']?.toString().trim() ?? '';

    print('   🏭 Extracted data:');
    print('   - id: $id');
    print('   - noplat: "$noplat"');
    print('   - tglSewa: "$tglSewa"');
    print('   - tglKembali: "$tglKembali"');

    return Penyewaan(
      id: id is int ? id : (id != null ? int.tryParse(id.toString()) ?? 0 : 0),
      noplatMobil: noplat,
      tanggalSewa: tglSewa,
      tanggalKembali: tglKembali,
    );
  }

  // Add this static method for safe parsing
  static Penyewaan? tryFromJson(dynamic json) {
    try {
      if (json is Map<String, dynamic>) {
        return Penyewaan.fromJson(json);
      } else if (json is Map) {
        return Penyewaan.fromJson(Map<String, dynamic>.from(json));
      }
      return null;
    } catch (e) {
      print('❌ Error in tryFromJson: $e');
      return null;
    }
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'noplat_mobil': noplatMobil,
      'tanggal_sewa': tanggalSewa,
      'tanggal_kembali': tanggalKembali,
    };
  }

  @override
  String toString() {
    return 'Penyewaan(id: $id, plat: "$noplatMobil", sewa: "$tanggalSewa", kembali: "$tanggalKembali")';
  }
}
