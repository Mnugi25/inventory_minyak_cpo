import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/supplier.dart';

class SupplierService {
  final String baseUrl =
      "https://692989439d311cddf34a4c76.mockapi.io/supplier"; 

 
  Future<List<Supplier>> getSupplier() async {
    final response = await http.get(Uri.parse(baseUrl));
    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return data.map((json) => Supplier.fromJson(json)).toList();
    } else {
      throw Exception("Gagal mengambil data supplier (code: ${response.statusCode})");
    }
  }


  Future<Supplier> addSupplier(Map<String, dynamic> supplierData) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {"Content-Type": "application/json"},
      body: json.encode(supplierData),
    );
    if (response.statusCode == 201) {
      return Supplier.fromJson(json.decode(response.body));
    } else {
      throw Exception("Gagal menambahkan supplier (code: ${response.statusCode})");
    }
  }

 
  Future<Supplier> updateSupplier(String id, Map<String, dynamic> supplierData) async {
    final response = await http.put(
      Uri.parse("$baseUrl/$id"),
      headers: {"Content-Type": "application/json"},
      body: json.encode(supplierData),
    );
    if (response.statusCode == 200) {
      return Supplier.fromJson(json.decode(response.body));
    } else {
      throw Exception("Gagal mengupdate supplier (code: ${response.statusCode})");
    }
  }

 
  Future<void> deleteSupplier(String id) async {
    final response = await http.delete(Uri.parse("$baseUrl/$id"));
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception("Gagal menghapus supplier (code: ${response.statusCode})");
    }
  }
}