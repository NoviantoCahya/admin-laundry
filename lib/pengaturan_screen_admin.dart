import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'login_screen_admin.dart';

class PengaturanAdminScreen extends StatefulWidget {
  const PengaturanAdminScreen({super.key});

  @override
  State<PengaturanAdminScreen> createState() => _PengaturanAdminScreenState();
}

class _PengaturanAdminScreenState extends State<PengaturanAdminScreen> {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<void> _logout() async {
    await _auth.signOut();
    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreenAdmin()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F0FA),

      // APPBAR BIRU ATAS SEPERTI GAMBAR
      appBar: AppBar(
        backgroundColor: const Color(0xFF2196F3),
        elevation: 0,
        centerTitle: true, // 🔥 Tambahkan ini agar judul benar-benar di tengah
        title: const Text(
          "Pengaturan",
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: ListView(
        children: [
          _buildMenu("Printer", () {}),
          _buildMenu("Atur Pesan", () {}),
          _buildMenu("Ganti Password", () async {
            await _auth.sendPasswordResetEmail(
              email: _auth.currentUser!.email!,
            );
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("Link reset password telah dikirim"),
              ),
            );
          }),
          _buildMenu("Beri Ulasan", () {}),
          _buildMenu("Tentang Matik Laundry", () {}),
          _buildMenu("Bagikan Kode Referral Anda", () {}),

          const SizedBox(height: 20),

          // LOGOUT MERAH SEPERTI GAMBAR
          InkWell(
            onTap: _logout,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    "Keluar",
                    style: TextStyle(fontSize: 18, color: Colors.black87),
                  ),
                  Icon(Icons.logout, color: Colors.red, size: 28),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ITEM LIST (GARIS PEMISAH SEPERTI DI GAMBAR)
  Widget _buildMenu(String title, VoidCallback onTap) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            color: Colors.white,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title, style: const TextStyle(fontSize: 18)),
                const Icon(
                  Icons.arrow_forward_ios,
                  size: 18,
                  color: Color(0xFF2196F3),
                ),
              ],
            ),
          ),
        ),
        Container(height: 1, color: Colors.grey.shade300),
      ],
    );
  }
}
