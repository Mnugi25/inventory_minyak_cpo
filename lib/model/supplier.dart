class Supplier {
  final String id;
  final String namaSupplier;
  final String alamat;
  final String kontak;
  final String email;

  Supplier({
    required this.id,
    required this.namaSupplier,
    required this.alamat,
    required this.kontak,
    required this.email,
  });

  factory Supplier.fromJson(Map<String, dynamic> json) {
    return Supplier(
      id: json['id'] ?? '',
      namaSupplier: json['nama_supplier'] ?? '',
      alamat: json['alamat'] ?? '',
      kontak: json['kontak'] ?? '',
      email: json['email'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nama_supplier': namaSupplier,
      'alamat': alamat,
      'kontak': kontak,
      'email': email,
    };
  }
}