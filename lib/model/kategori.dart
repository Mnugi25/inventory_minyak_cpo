class Kategori {
  final String id;
  final String nama;

  Kategori({
    required this.id,
    required this.nama,
  });

  // Parsing dari JSON ke object Kategori
  factory Kategori.fromJson(Map<String, dynamic> json) {
    return Kategori(
      id: json['id']?.toString() ?? '',
      nama: json['nama'] ?? '',
    );
  }

  // Konversi object Kategori ke JSON
  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "nama": nama,
    };
  }

  // Copy object dengan perubahan tertentu
  Kategori copyWith({
    String? id,
    String? nama,
  }) {
    return Kategori(
      id: id ?? this.id,
      nama: nama ?? this.nama,
    );
  }
}