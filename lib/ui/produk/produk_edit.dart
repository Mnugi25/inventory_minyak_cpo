import 'package:flutter/material.dart';
import '../../model/produk.dart';
import '../../model/supplier.dart';
import '../../model/kategori.dart';
import '../../service/produk_service.dart';
import '../../service/supplier_service.dart';
import '../../service/kategori_service.dart';

class ProdukEditPage extends StatefulWidget {
  final Produk produk;

  const ProdukEditPage({super.key, required this.produk});

  @override
  State<ProdukEditPage> createState() => _ProdukEditPageState();
}

class _ProdukEditPageState extends State<ProdukEditPage> {
  final _formKey = GlobalKey<FormState>();
  final ProdukService _produkService = ProdukService();
  final SupplierService _supplierService = SupplierService();
  final KategoriService _kategoriService = KategoriService();

  late TextEditingController _namaController;
  late TextEditingController _volumeController;
  late TextEditingController _stokController;

  List<Supplier> supplierList = [];
  List<Kategori> kategoriList = [];
  String? selectedSupplierId;
  String? selectedKategoriId;

  @override
  void initState() {
    super.initState();
    _namaController = TextEditingController(text: widget.produk.namaProduk);
    _volumeController = TextEditingController(text: widget.produk.volume.toString());
    _stokController = TextEditingController(text: widget.produk.stok.toString());
    selectedSupplierId = widget.produk.supplierId;
    selectedKategoriId = widget.produk.kategoriId;
    _loadDropdownData();
  }

  Future<void> _loadDropdownData() async {
    final suppliers = await _supplierService.getSupplier();
    final kategoris = await _kategoriService.getKategori();
    setState(() {
      supplierList = suppliers;
      kategoriList = kategoris;
    });
  }

  Future<void> _updateProduk() async {
    if (_formKey.currentState!.validate()) {
      final updatedProduk = widget.produk.copyWith(
        namaProduk: _namaController.text.trim(),
        volume: double.tryParse(_volumeController.text.trim()) ?? 0,
        stok: int.tryParse(_stokController.text.trim()) ?? 0,
        supplierId: selectedSupplierId ?? '',
        kategoriId: selectedKategoriId ?? '',
        kategoriNama: kategoriList
            .firstWhere((k) => k.id == selectedKategoriId,
                orElse: () => Kategori(id: '', nama: 'Unknown'))
            .nama,
      );

      try {
        await _produkService.updateProduk(updatedProduk);
        if (!mounted) return;
        Navigator.pop(context, true);
      } catch (e) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Gagal mengedit produk: $e")),
        );
      }
    }
  }

  @override
  void dispose() {
    _namaController.dispose();
    _volumeController.dispose();
    _stokController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB), 
      appBar: AppBar(
        title: const Text("Edit Produk", style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF1E3A8A), 
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 2,
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 32),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Card(
              elevation: 8,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(color: Colors.grey.shade300, width: 1),
              ),
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _namaController,
                        decoration: InputDecoration(
                          labelText: "Nama Produk",
                          hintText: "Masukkan nama produk",
                          prefixIcon: const Icon(Icons.oil_barrel),
                          filled: true,
                          fillColor: Colors.grey.shade50,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        validator: (v) => v == null || v.isEmpty ? "Wajib diisi" : null,
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _volumeController,
                        decoration: InputDecoration(
                          labelText: "Volume (ton)",
                          hintText: "Masukkan volume per unit",
                          prefixIcon: const Icon(Icons.scale),
                          filled: true,
                          fillColor: Colors.grey.shade50,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        keyboardType: TextInputType.number,
                        validator: (v) => v == null || v.isEmpty ? "Wajib diisi" : null,
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _stokController,
                        decoration: InputDecoration(
                          labelText: "Stok",
                          hintText: "Masukkan jumlah stok",
                          prefixIcon: const Icon(Icons.inventory),
                          filled: true,
                          fillColor: Colors.grey.shade50,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        keyboardType: TextInputType.number,
                        validator: (v) => v == null || v.isEmpty ? "Wajib diisi" : null,
                      ),
                      const SizedBox(height: 16),
                      DropdownButtonFormField<String>(
                        value: selectedSupplierId,
                        decoration: InputDecoration(
                          labelText: "Supplier",
                          prefixIcon: const Icon(Icons.local_shipping),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        items: supplierList.map((s) {
                          return DropdownMenuItem<String>(
                            value: s.id,
                            child: Text(s.namaSupplier),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            selectedSupplierId = value;
                          });
                        },
                        validator: (v) => v == null || v.isEmpty ? "Wajib pilih supplier" : null,
                      ),
                      const SizedBox(height: 16),
                      DropdownButtonFormField<String>(
                        value: selectedKategoriId,
                        decoration: InputDecoration(
                          labelText: "Kategori",
                          prefixIcon: const Icon(Icons.category),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        items: kategoriList.map((k) {
                          return DropdownMenuItem<String>(
                            value: k.id,
                            child: Text(k.nama),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            selectedKategoriId = value;
                          });
                        },
                        validator: (v) => v == null || v.isEmpty ? "Wajib pilih kategori" : null,
                      ),
                      const SizedBox(height: 24),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          icon: const Icon(Icons.save, color: Colors.white),
                          label: const Text("Update"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF1E3A8A), 
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          onPressed: _updateProduk,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}