import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/kategori.dart';

class KategoriService {
  final String kategoriUrl = "https://692edf7691e00bafccd5bb40.mockapi.io/kategori";

  // Ambil semua kategori
  Future<List<Kategori>> getKategori() async {
    final res = await http.get(Uri.parse(kategoriUrl));
    if (res.statusCode != 200) {
      throw Exception("Gagal mengambil data kategori");
    }
    final List<dynamic> json = jsonDecode(res.body);
    return json.map((e) => Kategori.fromJson(e)).toList();
  }

  // Tambah kategori baru
  Future<void> createKategori(Kategori kategori) async {
    final res = await http.post(
      Uri.parse(kategoriUrl),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(kategori.toJson()),
    );
    if (res.statusCode != 201) {
      throw Exception("Gagal menambah kategori");
    }
  }

  // Update kategori
  Future<void> updateKategori(Kategori kategori) async {
    final url = "$kategoriUrl/${kategori.id}";
    final res = await http.put(
      Uri.parse(url),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(kategori.toJson()),
    );
    if (res.statusCode != 200) {
      throw Exception("Gagal mengedit kategori");
    }
  }

  // Hapus kategori
  Future<void> deleteKategori(String id) async {
    final url = "$kategoriUrl/$id";
    final res = await http.delete(Uri.parse(url));
    if (res.statusCode != 200) {
      throw Exception("Gagal menghapus kategori");
    }
  }
}