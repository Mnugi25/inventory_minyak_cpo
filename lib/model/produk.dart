class Produk {
  final String id;
  final String namaProduk;
  final double volume;
  final int stok;
  final String supplierId;
  final DateTime tanggalMasuk;
  final String kategoriId;
  String? kategoriNama; 

  Produk({
    required this.id,
    required this.namaProduk,
    required this.volume,
    required this.stok,
    required this.supplierId,
    required this.tanggalMasuk,
    required this.kategoriId,
    this.kategoriNama,
  });

  factory Produk.fromJson(Map<String, dynamic> json) {
    return Produk(
      id: json['id']?.toString() ?? '',
      namaProduk: json['nama_produk'] ?? '',
      volume: double.tryParse(json['volume'].toString()) ?? 0,
      stok: int.tryParse(json['stok'].toString()) ?? 0,
      supplierId: json['supplier_id']?.toString() ?? '',
      tanggalMasuk: DateTime.tryParse(json['tanggal_masuk'] ?? '') ?? DateTime.now(),
      kategoriId: json['kategori_id']?.toString() ?? '',
      kategoriNama: json['kategori_nama'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "nama_produk": namaProduk,
      "volume": volume,
      "stok": stok,
      "supplier_id": supplierId,
      "tanggal_masuk": tanggalMasuk.toIso8601String(),
      "kategori_id": kategoriId,
      "kategori_nama": kategoriNama,
    };
  }

  Produk copyWith({
    String? id,
    String? namaProduk,
    double? volume,
    int? stok,
    String? supplierId,
    DateTime? tanggalMasuk,
    String? kategoriId,
    String? kategoriNama,
  }) {
    return Produk(
      id: id ?? this.id,
      namaProduk: namaProduk ?? this.namaProduk,
      volume: volume ?? this.volume,
      stok: stok ?? this.stok,
      supplierId: supplierId ?? this.supplierId,
      tanggalMasuk: tanggalMasuk ?? this.tanggalMasuk,
      kategoriId: kategoriId ?? this.kategoriId,
      kategoriNama: kategoriNama ?? this.kategoriNama,
    );
  }
}