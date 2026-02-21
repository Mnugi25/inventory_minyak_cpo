import 'package:flutter/material.dart';
import '../../model/kategori.dart';
import '../../service/kategori_service.dart';
import 'kategori_form.dart';
import 'kategori_edit.dart';
import 'kategori_detail.dart';
import '../sidebar_menu.dart';

class KategoriPage extends StatefulWidget {
  const KategoriPage({super.key});

  @override
  State<KategoriPage> createState() => _KategoriPageState();
}

class _KategoriPageState extends State<KategoriPage> {
  final KategoriService _kategoriService = KategoriService();
  List<Kategori> kategoriList = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadKategori();
  }

  Future<void> _loadKategori() async {
    try {
      final data = await _kategoriService.getKategori();
      setState(() {
        kategoriList = data;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Gagal memuat kategori: $e")),
      );
    }
  }

  Future<void> _hapusKategori(String id) async {
    try {
      await _kategoriService.deleteKategori(id);
      _loadKategori();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Kategori berhasil dihapus"),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Gagal menghapus kategori: $e")),
      );
    }
  }

  Color _getAccentColor(String nama) {
    switch (nama.toLowerCase()) {
      case "cpo mentah":
        return Colors.green.shade400;
      case "cpo olahan":
        return Colors.deepOrange.shade400;
      case "cpo premium":
        return Colors.deepPurple.shade400;
      default:
        return Colors.blueGrey.shade400;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        title: const Text("Kategori", style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF1E3A8A),
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 2,
      ),
      drawer: const SidebarMenu(),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : kategoriList.isEmpty
              ? const Center(child: Text("Belum ada kategori"))
              : ListView.builder(
                  itemCount: kategoriList.length,
                  itemBuilder: (context, index) {
                    final kategori = kategoriList[index];
                    final accentColor = _getAccentColor(kategori.nama);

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
                            child: const Icon(Icons.category, color: Colors.white),
                          ),

                          // ✅ TITLE SAJA (SUBTITLE DIHAPUS)
                          title: Text(
                            kategori.nama,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              color: Colors.black87,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),

                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => KategoriDetailPage(kategori: kategori),
                              ),
                            );
                          },

                          trailing: Wrap(
                            spacing: 4,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.edit, size: 20, color: Colors.blue),
                                onPressed: () async {
                                  final result = await Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => KategoriEditPage(kategori: kategori),
                                    ),
                                  );
                                  if (result == true) _loadKategori();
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
                                      content: const Text("Yakin ingin menghapus kategori ini?"),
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
                                            _hapusKategori(kategori.id);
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
                        ),
                      ),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: const Color(0xFF1E3A8A),
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text("Tambah Kategori", style: TextStyle(color: Colors.white)),
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const KategoriForm()),
          );
          if (result == true) _loadKategori();
        },
      ),
    );
  }
}