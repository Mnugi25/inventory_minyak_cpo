import 'package:flutter/material.dart';
import '../widgets/card.dart';            
import '../widgets/produk_table.dart';   
import '../widgets/supplier_table.dart'; 
import '../../model/produk.dart';
import '../../model/supplier.dart';
import '../../service/produk_service.dart';
import '../../service/supplier_service.dart';
import '../../service/kategori_service.dart';
import '../sidebar_menu.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final ProdukService _produkService = ProdukService();
  final SupplierService _supplierService = SupplierService();
  final KategoriService _kategoriService = KategoriService();

  Map<String, double> volumeKategori = {};
  Map<String, int> stokKategori = {};
  bool isLoading = true;
  String? errorMessage;

  int totalSupplier = 0;
  int totalKategori = 0;
  List<Supplier> supplierList = [];
  List<Produk> produkList = [];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      final produkData = await _produkService.getProdukWithKategori();
      final supplierData = await _supplierService.getSupplier();
      final kategoriData = await _kategoriService.getKategori();

      final Map<String, double> tempVolume = {};
      final Map<String, int> tempStok = {};

      for (var item in produkData) {
        final kategori = item.kategoriNama ?? 'Unknown';
        final totalVolume = item.volume * item.stok;
        tempVolume[kategori] = (tempVolume[kategori] ?? 0.0) + totalVolume;
        tempStok[kategori] = (tempStok[kategori] ?? 0) + item.stok;
      }

      setState(() {
        volumeKategori = tempVolume;
        stokKategori = tempStok;
        supplierList = supplierData;
        produkList = produkData;
        totalSupplier = supplierData.length;
        totalKategori = kategoriData.length;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        errorMessage = "Gagal mengambil data dari server: $e";
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final totalVolumeAll = volumeKategori.values.fold(0.0, (a, b) => a + b);
    final totalStokAll = stokKategori.values.fold(0, (a, b) => a + b);

    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        title: const Text("Dashboard", style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF1E3A8A),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      drawer: const SidebarMenu(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: isLoading
              ? const Center(child: CircularProgressIndicator())
              : errorMessage != null
                  ? Center(child: Text(errorMessage!))
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                    
                        Row(
                          children: [
                            Expanded(
                              child: CardWidget(
                                title: "Total Volume",
                                // tampilkan tanpa koma desimal
                                value: "${totalVolumeAll.toStringAsFixed(0)} Ton",
                                icon: Icons.oil_barrel,
                                gradientColors: [Colors.green.shade600, Colors.green.shade400],
                                iconColor: Colors.white,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: CardWidget(
                                title: "Jumlah Supplier",
                                value: "$totalSupplier",
                                icon: Icons.local_shipping,
                                gradientColors: [Colors.blueGrey.shade700, Colors.blueGrey.shade500],
                                iconColor: Colors.white,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: CardWidget(
                                title: "Jumlah Kategori",
                                value: "$totalKategori",
                                icon: Icons.category,
                                gradientColors: [Colors.indigo.shade600, Colors.indigo.shade400],
                                iconColor: Colors.white,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: CardWidget(
                                title: "Jumlah Stok",
                                value: "$totalStokAll Unit",
                                icon: Icons.inventory,
                                gradientColors: [Colors.teal.shade600, Colors.teal.shade400],
                                iconColor: Colors.white,
                              ),
                            ),
                          ],
                        ),

                        // Produk 
                        const SizedBox(height: 24),
                        const Text("Daftar Produk",
                            style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF1E3A8A))),
                        const SizedBox(height: 12),
                        ProdukTable(produkList: produkList),

                        // Supplier 
                        const SizedBox(height: 24),
                        const Text("Daftar Supplier",
                            style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF1E3A8A))),
                        const SizedBox(height: 12),
                        SupplierTable(supplierList: supplierList),
                      ],
                    ),
        ),
      ),
    );
  }
}