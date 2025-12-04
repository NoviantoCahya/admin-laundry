import 'package:flutter/material.dart';

class MengelolaPemesananScreenAdmin extends StatefulWidget {
  const MengelolaPemesananScreenAdmin({super.key});

  @override
  State<MengelolaPemesananScreenAdmin> createState() =>
      _MengelolaPemesananScreenAdminState();
}

class _MengelolaPemesananScreenAdminState
    extends State<MengelolaPemesananScreenAdmin> {
  List<int> daftarPemesanan = [1, 2, 3];

  void tambahPemesanan() {
    setState(() {
      daftarPemesanan.add(daftarPemesanan.length + 1);
    });
  }

  void aksiPlus(int index) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Tombol + ditekan pada item ${index + 1}")),
    );
  }

  void simpan() {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Data pemesanan disimpan")));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F0FA),

      // ================================
      //         APPBAR BIRU FIX
      // ================================
      appBar: AppBar(
        backgroundColor: Colors.blue,
        elevation: 0,
        automaticallyImplyLeading: false,
        centerTitle: true,

        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back, color: Colors.white, size: 28),
        ),

        title: const Text(
          "Pemesanan",
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 10),

            // Tombol Tambah Pemesanan
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: tambahPemesanan,
                icon: const Icon(Icons.add),
                label: const Text("Tambah Pemesanan"),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),

            const SizedBox(height: 15),

            // List Item Pemesanan
            Expanded(
              child: ListView.builder(
                itemCount: daftarPemesanan.length,
                itemBuilder: (context, index) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black54),
                      borderRadius: BorderRadius.circular(10),
                      color: Colors.white,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Pemesanan", style: TextStyle(fontSize: 16)),
                        InkWell(
                          onTap: () => aksiPlus(index),
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.black),
                            ),
                            child: const Icon(Icons.add, size: 18),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Tombol Simpan
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: simpan,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue[400],
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text(
                  "Simpan",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
