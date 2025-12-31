class Mobil {
  final int? id;
  final String noplatMobil;
  final String merk;
  final String warna;

  Mobil({
    this.id,
    required this.noplatMobil,
    required this.merk,
    required this.warna,
  });

  factory Mobil.fromJson(Map<String, dynamic> json) {
    // PASTIKAN tidak null dan convert ke String
    final id = json['id'];
    final noplat = json['noplat_mobil']?.toString() ?? '';
    final merk = json['merk']?.toString() ?? '';
    final warna = json['warna']?.toString() ?? '';

    print(
      '   🏭 Creating Mobil: id=$id, noplat="$noplat", merk="$merk", warna="$warna"',
    );

    return Mobil(
      id: id is int ? id : int.tryParse(id?.toString() ?? '0') ?? 0,
      noplatMobil: noplat,
      merk: merk,
      warna: warna,
    );
  }

  Map<String, dynamic> toJson() {
    return {'noplat_mobil': noplatMobil, 'merk': merk, 'warna': warna};
  }

  @override
  String toString() {
    return 'Mobil(id: $id, plat: "$noplatMobil", merk: "$merk", warna: "$warna")';
  }
}
