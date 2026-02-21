import 'package:flutter/material.dart';
import '../../model/supplier.dart';
import '../../service/supplier_service.dart';
import '../sidebar_menu.dart';
import './supplier_form.dart';
import './supplier_edit.dart';
import './supplier_detail.dart';

class SupplierPage extends StatefulWidget {
  const SupplierPage({super.key});

  @override
  State<SupplierPage> createState() => _SupplierPageState();
}

class _SupplierPageState extends State<SupplierPage> {
  final SupplierService _supplierService = SupplierService();
  List<Supplier> supplierList = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadSupplier();
  }

  Future<void> _loadSupplier() async {
    try {
      final data = await _supplierService.getSupplier();
      setState(() {
        supplierList = data;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Gagal mengambil data supplier: $e")),
      );
    }
  }

  Future<void> _hapusSupplier(String id) async {
    try {
      await _supplierService.deleteSupplier(id);
      _loadSupplier();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Supplier berhasil dihapus"),
        backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Gagal menghapus supplier: $e")),
      );
    }
  }

  Color _getAccentColor(String namaSupplier) {
    // Bisa disesuaikan: misalnya berdasarkan huruf awal supplier
    if (namaSupplier.toLowerCase().contains("indo")) {
      return Colors.blueAccent;
    } else if (namaSupplier.toLowerCase().contains("sawit")) {
      return Colors.green;
    }
    return Colors.teal;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        title: const Text("Supplier", style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF1E3A8A),
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 2,
      ),
      drawer: const SidebarMenu(),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : supplierList.isEmpty
              ? const Center(child: Text("Tidak ada supplier"))
              : ListView.builder(
                  itemCount: supplierList.length,
                  itemBuilder: (context, index) {
                    final supplier = supplierList[index];
                    final accentColor = _getAccentColor(supplier.namaSupplier);

                    return Card(
                      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      elevation: 6,
                      color: Colors.white, 
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border(
                            left: BorderSide(color: accentColor, width: 5), 
                          ),
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          leading: CircleAvatar(
                            backgroundColor: accentColor, // solid kontras
                            child: const Icon(Icons.local_shipping, color: Colors.white),
                          ),
                          title: Text(
                            supplier.namaSupplier,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              color: Colors.black87,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Alamat: ${supplier.alamat}",
                                  style: const TextStyle(fontSize: 12, color: Colors.black87)),
                              Text("Kontak: ${supplier.kontak}",
                                  style: const TextStyle(fontSize: 12, color: Colors.black87)),
                              Text("Email: ${supplier.email}",
                                  style: const TextStyle(fontSize: 12, color: Colors.black54)),
                            ],
                          ),
                          trailing: Wrap(
                            spacing: 4,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.edit, size: 20, color: Colors.blue),
                                onPressed: () async {
                                  final result = await Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => SupplierEditPage(supplier: supplier),
                                    ),
                                  );
                                  if (result == true) _loadSupplier();
                                },
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete, size: 20, color: Colors.red),
                                onPressed: () {
                                  showDialog(
                                    context: context,
                                    builder: (ctx) => AlertDialog(
                                      shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(12)),
                                      title: const Text("Konfirmasi"),
                                      content: const Text("Yakin ingin menghapus supplier ini?"),
                                      actions: [
                                        TextButton(
                                          style: TextButton.styleFrom(
                                              backgroundColor: Colors.grey.shade400),
                                          onPressed: () => Navigator.pop(ctx),
                                          child: const Text("Batal",
                                              style: TextStyle(color: Colors.white)),
                                        ),
                                        ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                              backgroundColor: Colors.red.shade600),
                                          onPressed: () {
                                            Navigator.pop(ctx);
                                            _hapusSupplier(supplier.id);
                                          },
                                          child: const Text("Hapus",
                                              style: TextStyle(color: Colors.white)),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => SupplierDetail(supplier: supplier),
                              ),
                            );
                          },
                        ),
                      ),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: const Color(0xFF1E3A8A),
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text("Tambah Supplier", style: TextStyle(color: Colors.white)),
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const SupplierForm()),
          );
          if (result == true) {
            _loadSupplier();
          }
        },
      ),
    );
  }
}