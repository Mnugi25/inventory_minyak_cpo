import 'package:flutter/material.dart';
import '../../model/produk.dart';

class ProdukTable extends StatelessWidget {
  final List<Produk> produkList;

  const ProdukTable({super.key, required this.produkList});

  @override
  Widget build(BuildContext context) {
    return produkList.isEmpty
        ? const Text("Belum ada data produk.")
        : Card(
            elevation: 4,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(
                  headingRowHeight: 40,
                  dataRowHeight: 40,
                  columnSpacing: 24,
                  dividerThickness: 0.7,
                  headingRowColor: MaterialStateProperty.all(const Color(0xFF1E3A8A)),
                  headingTextStyle: const TextStyle(
                      color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
                  dataTextStyle: const TextStyle(color: Colors.black87, fontSize: 12),
                  columns: const [
                    DataColumn(label: Text("Nama Produk")),
                    DataColumn(label: Text("Kategori")),
                    DataColumn(label: Text("Volume/Unit")),
                    DataColumn(label: Text("Stok")),
                    DataColumn(label: Text("Total Volume")),
                    DataColumn(label: Text("Tanggal Masuk")),
                  ],
                  rows: produkList.asMap().entries.map((entry) {
                    final index = entry.key;
                    final p = entry.value;
                    final isEven = index % 2 == 0;
                    return DataRow(
                      color: MaterialStateProperty.resolveWith<Color?>(
                        (Set states) => isEven ? Colors.grey.shade100 : Colors.white,
                      ),
                      cells: [
                        DataCell(Text(p.namaProduk)),
                        DataCell(Text(p.kategoriNama ?? "-")),
                        // ✅ Volume/Unit tanpa koma desimal
                        DataCell(Text("${p.volume.toStringAsFixed(0)} Ton")),
                        DataCell(Text(p.stok.toString())),
                        // ✅ Total Volume tanpa koma desimal
                        DataCell(Text("${(p.volume * p.stok).toStringAsFixed(0)} Ton")),
                        DataCell(Text(p.tanggalMasuk.toLocal().toString().split(' ')[0])),
                      ],
                    );
                  }).toList(),
                ),
              ),
            ),
          );
  }
}