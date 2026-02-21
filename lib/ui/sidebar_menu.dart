import 'package:flutter/material.dart';
import 'produk/produk_page.dart';
import 'dashboard/dashboard_page.dart';
import '../ui/supplier/supplier_page.dart';
import '../ui/kategori/kategori_page.dart';
import '../ui/auth/login_page.dart';

class SidebarMenu extends StatelessWidget {
  const SidebarMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: const Color(0xFFF9FAFB), // abu-abu terang 
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF1E3A8A), Color(0xFF3B82F6)], // biru navy → biru cerah
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  "CPO Inventory",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  "Admin Menu",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),

          //  Menu Items 
          _buildMenuItem(
            context,
            icon: Icons.dashboard,
            label: "Dashboard",
            destination: const DashboardPage(),
            iconColor: Colors.teal,
          ),
          _buildMenuItem(
            context,
            icon: Icons.category,
            label: "Kategori",
            destination: const KategoriPage(),
            iconColor: Colors.indigo,
          ),
          _buildMenuItem(
            context,
            icon: Icons.local_shipping,
            label: "Supplier",
            destination: const SupplierPage(),
            iconColor: Colors.green,
          ),
           _buildMenuItem(
            context,
            icon: Icons.inventory,
            label: "Produk",
            destination: const ProdukPage(),
            iconColor: Colors.orange,
          ),

          //  Logout 
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text(
              "Logout",
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            onTap: () {
              Navigator.of(context).pop(); // tutup drawer
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const LoginPage()),
              );
            },
          ),
        ],
      ),
    );
  }

  //  Helper 
  Widget _buildMenuItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required Widget destination,
    Color iconColor = Colors.blueGrey,
  }) {
    return ListTile(
      leading: Icon(icon, color: iconColor),
      title: Text(
        label,
        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
      ),
      onTap: () {
        Navigator.of(context).pop(); // tutup drawer
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => destination),
        );
      },
      hoverColor: Colors.blueGrey.shade50, // efek hover
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }
}