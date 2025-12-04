import 'package:flutter/material.dart';

class MengelolaLayananScreenAdmin extends StatefulWidget {
  const MengelolaLayananScreenAdmin({super.key});

  @override
  State<MengelolaLayananScreenAdmin> createState() =>
      _MengelolaLayananScreenAdminState();
}

class _MengelolaLayananScreenAdminState
    extends State<MengelolaLayananScreenAdmin> {
  List<int> daftarLayanan = [1, 2, 3];

  void tambahLayanan() {
    setState(() {
      daftarLayanan.add(daftarLayanan.length + 1);
    });
  }

  void detailLayanan(int index) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Buka detail layanan ke-${index + 1}")),
    );
  }

  void simpan() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Data layanan berhasil disimpan")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F0FA),

      body: Column(
        children: [
          /// ------------------------------------------------
          ///                HEADER BIRU
          /// ------------------------------------------------
          Container(
            padding: const EdgeInsets.only(
              top: 45,
              left: 10,
              right: 10,
              bottom: 15,
            ),
            width: double.infinity,
            decoration: const BoxDecoration(color: Colors.blue),
            child: Stack(
              alignment: Alignment.center,
              children: [
                /// Panah kiri
                Align(
                  alignment: Alignment.centerLeft,
                  child: IconButton(
                    icon: const Icon(
                      Icons.arrow_back,
                      color: Colors.white,
                      size: 28,
                    ),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),

                /// Judul di tengah
                const Text(
                  "Layanan & Harga",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          /// ------------------------------------------------
          ///             KONTEN HALAMAN
          /// ------------------------------------------------
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: tambahLayanan,
                      icon: const Icon(Icons.add),
                      label: const Text("Tambah Layanan & Harga"),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  Expanded(
                    child: ListView.builder(
                      itemCount: daftarLayanan.length,
                      itemBuilder: (context, index) {
                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 16,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.black54),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                "Layanan",
                                style: TextStyle(fontSize: 16),
                              ),
                              InkWell(
                                onTap: () => detailLayanan(index),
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

                  /// Tombol simpan (tidak terlalu bawah lagi)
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
          ),
        ],
      ),
    );
  }
}
