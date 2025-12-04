import 'package:flutter/material.dart';

class LaporanAdminScreen extends StatelessWidget {
  const LaporanAdminScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F0FA),

      appBar: AppBar(
        backgroundColor: Colors.blue,
        elevation: 0,
        automaticallyImplyLeading: false, // penting! jangan ada tombol back
        title: Row(
          children: const [
            Expanded(child: SizedBox()), // ruang kosong kiri
            Text(
              "Laporan",
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            Expanded(
              child: SizedBox(),
            ), // ruang kosong kanan -> judul pasti center
          ],
        ),
      ),

      body: const Center(
        child: Text("Halaman Laporan", style: TextStyle(fontSize: 18)),
      ),
    );
  }
}
