import 'package:flutter/material.dart';
import '../../model/supplier.dart';

class SupplierTable extends StatelessWidget {
  final List<Supplier> supplierList;

  const SupplierTable({super.key, required this.supplierList});

  @override
  Widget build(BuildContext context) {
    return supplierList.isEmpty
        ? const Text("Belum ada data supplier.")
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
                    DataColumn(label: Text("Nama Supplier")),
                    DataColumn(label: Text("Alamat")),
                    DataColumn(label: Text("Kontak")),
                    DataColumn(label: Text("Email")),
                  ],
                  rows: supplierList.asMap().entries.map((entry) {
                    final index = entry.key;
                    final s = entry.value;
                    final isEven = index % 2 == 0;
                    return DataRow(
                      color: MaterialStateProperty.resolveWith<Color?>(
                        (Set states) => isEven ? Colors.grey.shade100 : Colors.white,
                      ),
                      cells: [
                        DataCell(Text(s.namaSupplier)),
                        DataCell(Text(s.alamat)),
                        DataCell(Text(s.kontak)),
                        DataCell(Text(s.email)),
                      ],
                    );
                  }).toList(),
                ),
              ),
            ),
          );
  }
}