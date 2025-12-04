import 'package:flutter/material.dart';
import 'mengelola_pemesanan_screen_admin.dart';
import 'mengelola_layanan_screen_admin.dart';
import 'verifikasi_pembayaran_screen_admin.dart';

class BerandaAdmin extends StatelessWidget {
  const BerandaAdmin({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F0FA),

      // ================================
      //           APPBAR BIRU
      // ================================
      appBar: AppBar(
        backgroundColor: Colors.blue,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Beranda",
          style: TextStyle(
            fontSize: 22,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header kotak besar
            Container(
              height: 120,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(16),
              ),
            ),

            const SizedBox(height: 32),

            // Menu
            Wrap(
              alignment: WrapAlignment.spaceEvenly,
              spacing: 20,
              runSpacing: 20,
              children: [
                _buildMenuItem(
                  icon: Icons.assignment,
                  color: Colors.blue,
                  label: "Melihat &\nMengelola Pemesanan",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const MengelolaPemesananScreenAdmin(),
                      ),
                    );
                  },
                ),
                _buildMenuItem(
                  icon: Icons.build,
                  color: Colors.green,
                  label: "Mengelola\nLayanan & Harga",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const MengelolaLayananScreenAdmin(),
                      ),
                    );
                  },
                ),
                _buildMenuItem(
                  icon: Icons.credit_card,
                  color: Colors.orange,
                  label: "Verifikasi\nPembayaran",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const VerifikasiPembayaranScreenAdmin(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required Color color,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 90,
        child: Column(
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: Colors.white,
              child: Icon(icon, size: 30, color: color),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                height: 1.3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
