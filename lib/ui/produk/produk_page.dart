import 'package:flutter/material.dart';
import '../../model/produk.dart';
import '../../model/supplier.dart';
import '../../model/kategori.dart';
import '../../service/produk_service.dart';
import '../../service/supplier_service.dart';
import '../../service/kategori_service.dart';
import 'produk_form.dart';
import 'produk_edit.dart';
import 'produk_detail.dart';
import '../sidebar_menu.dart';

class ProdukPage extends StatefulWidget {
  const ProdukPage({super.key});

  @override
  State<ProdukPage> createState() => _ProdukPageState();
}

class _ProdukPageState extends State<ProdukPage> {
  final ProdukService _produkService = ProdukService();
  final SupplierService _supplierService = SupplierService();
  final KategoriService _kategoriService = KategoriService();

  List<Produk> produkList = [];
  List<Supplier> supplierList = [];
  List<Kategori> kategoriList = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      final produkData = await _produkService.getProduk();
      final supplierData = await _supplierService.getSupplier();
      final kategoriData = await _kategoriService.getKategori();
      if (!mounted) return;
      setState(() {
        produkList = produkData;
        supplierList = supplierData;
        kategoriList = kategoriData;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Gagal mengambil data: $e")),
      );
    }
  }

  Future<void> _hapusProduk(String id) async {
    try {
      await _produkService.deleteProduk(id);
      _loadData();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Produk berhasil dihapus"),
        backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Gagal menghapus produk: $e")),
      );
    }
  }

  String _getSupplierName(String supplierId) {
    final supplier = supplierList.firstWhere(
      (s) => s.id == supplierId,
      orElse: () => Supplier(id: '', namaSupplier: 'Unknown', alamat: '', kontak: '', email: ''),
    );
    return supplier.namaSupplier;
  }

  String _getKategoriName(String kategoriId) {
    final kategori = kategoriList.firstWhere(
      (k) => k.id == kategoriId,
      orElse: () => Kategori(id: '', nama: 'Unknown'),
    );
    return kategori.nama;
  }

  Color _getAccentColor(String kategoriName) {
    switch (kategoriName.toLowerCase()) {
      case "cpo mentah":
        return Colors.green.shade400;
      case "cpo olahan":
        return Colors.deepOrange.shade400;
      case "cpo premium":
        return Colors.deepPurple.shade400;
      default:
        return Colors.teal.shade400;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        title: const Text("Produk", style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF1E3A8A),
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 2,
      ),
      drawer: const SidebarMenu(),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : produkList.isEmpty
              ? const Center(child: Text("Tidak ada produk"))
              : ListView.builder(
                  itemCount: produkList.length,
                  itemBuilder: (context, index) {
                    final produk = produkList[index];
                    final supplierName = _getSupplierName(produk.supplierId);
                    final kategoriName = _getKategoriName(produk.kategoriId);
                    final accentColor = _getAccentColor(kategoriName);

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
                            backgroundColor: accentColor, 
                            child: const Icon(Icons.oil_barrel, color: Colors.white),
                          ),
                          title: Text(
                            produk.namaProduk,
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
                              Text("Kategori: $kategoriName",
                                  style: const TextStyle(fontSize: 12, color: Colors.black54)),
                              Text("Volume/Unit: ${produk.volume.toStringAsFixed(0)} Ton | Stok: ${produk.stok}",
                                  style: const TextStyle(fontSize: 12, color: Colors.black87)),
                              Text("Total Volume: ${(produk.volume * produk.stok).toStringAsFixed(0)} Ton",
                                  style: const TextStyle(fontSize: 12, color: Colors.black87)),
                              Text("Supplier: $supplierName",
                                  style: const TextStyle(fontSize: 12, color: Colors.black54)),
                              Text("Tanggal Masuk: ${produk.tanggalMasuk.toLocal().toString().split(' ')[0]}",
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
                                      builder: (_) => ProdukEditPage(produk: produk),
                                    ),
                                  );
                                  if (result == true) _loadData();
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
                                      content: const Text("Yakin ingin menghapus produk ini?"),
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
                                            _hapusProduk(produk.id);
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
                                builder: (_) => ProdukDetailPage(produk: produk),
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
        label: const Text("Tambah Produk", style: TextStyle(color: Colors.white)),
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const ProdukForm()),
          );
          if (result == true) {
            _loadData();
          }
        },
      ),
    );
  }
}