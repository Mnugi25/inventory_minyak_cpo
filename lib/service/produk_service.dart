import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/produk.dart';
import '../model/kategori.dart';

class ProdukService {
  final String produkUrl = "https://692989439d311cddf34a4c76.mockapi.io/produk";
  final String kategoriUrl = "https://692edf7691e00bafccd5bb40.mockapi.io/kategori";

  // Ambil produk + join kategoriNama
  Future<List<Produk>> getProdukWithKategori() async {
    final produkRes = await http.get(Uri.parse(produkUrl));
    final kategoriRes = await http.get(Uri.parse(kategoriUrl));

    if (produkRes.statusCode != 200 || kategoriRes.statusCode != 200) {
      throw Exception("Gagal mengambil data produk/kategori");
    }

    final List<dynamic> produkJson = jsonDecode(produkRes.body);
    final List<dynamic> kategoriJson = jsonDecode(kategoriRes.body);

    final kategoriList = kategoriJson.map((k) => Kategori.fromJson(k)).toList();
    final produkList = produkJson.map((p) => Produk.fromJson(p)).toList();

    for (var p in produkList) {
      final kategori = kategoriList.firstWhere(
        (k) => k.id == p.kategoriId,
        orElse: () => Kategori(id: '0', nama: p.kategoriNama ?? 'Unknown'),
      );
      p.kategoriNama = kategori.nama;
    }

    return produkList;
  }

  // Ambil produk tanpa join
  Future<List<Produk>> getProduk() async {
    final res = await http.get(Uri.parse(produkUrl));
    if (res.statusCode != 200) {
      throw Exception("Gagal mengambil produk");
    }
    final List<dynamic> json = jsonDecode(res.body);
    return json.map((e) => Produk.fromJson(e)).toList();
  }

  // Tambah produk
  Future<void> createProduk(Produk produk) async {
    final res = await http.post(
      Uri.parse(produkUrl),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(produk.toJson()),
    );

    if (res.statusCode != 201) {
      throw Exception("Gagal menambah produk (code: ${res.statusCode})");
    }
  }

  // Edit produk
  Future<void> updateProduk(Produk produk) async {
    final url = "$produkUrl/${produk.id}";
    final res = await http.put(
      Uri.parse(url),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(produk.toJson()),
    );

    if (res.statusCode != 200) {
      throw Exception("Gagal mengedit produk (code: ${res.statusCode})");
    }
  }

  // Hapus produk
  Future<void> deleteProduk(String id) async {
    final url = "$produkUrl/$id";
    final res = await http.delete(Uri.parse(url));

    if (res.statusCode != 200 && res.statusCode != 204) {
      throw Exception("Gagal menghapus produk (code: ${res.statusCode})");
    }
  }

  // Ambil kategori
  Future<List<Kategori>> getKategori() async {
    final res = await http.get(Uri.parse(kategoriUrl));
    if (res.statusCode != 200) {
      throw Exception("Gagal mengambil kategori");
    }
    final List<dynamic> json = jsonDecode(res.body);
    return json.map((e) => Kategori.fromJson(e)).toList();
  }
}