import 'package:flutter/material.dart';

class VerifikasiPembayaranScreenAdmin extends StatefulWidget {
  const VerifikasiPembayaranScreenAdmin({super.key});

  @override
  State<VerifikasiPembayaranScreenAdmin> createState() =>
      _VerifikasiPembayaranScreenAdminState();
}

class _VerifikasiPembayaranScreenAdminState
    extends State<VerifikasiPembayaranScreenAdmin> {
  List<int> transaksi = [1, 2, 3];

  void verifikasi() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Pembayaran berhasil diverifikasi")),
    );
  }

  void bukaDetail(int index) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Buka detail transaksi ke-${index + 1}")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F0FA),

      body: Column(
        children: [
          // -----------------------------------------------------
          //                   HEADER BIRU
          // -----------------------------------------------------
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
                // Tombol kembali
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

                // Judul di tengah
                const Text(
                  "Pembayaran",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          // -----------------------------------------------------
          //                       BODY
          // -----------------------------------------------------
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const SizedBox(height: 10),

                  // ============================
                  //      LIST TRANSAKSI
                  // ============================
                  Expanded(
                    child: ListView.builder(
                      itemCount: transaksi.length,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () => bukaDetail(index),
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 18,
                            ),
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.black87),
                              borderRadius: BorderRadius.circular(12),
                              color: Colors.white,
                            ),
                            child: const Text(
                              "Detail Transaksi",
                              style: TextStyle(fontSize: 16),
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  // ============================
                  //         TOMBOL VERIFIKASI
                  // ============================
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: verifikasi,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue[400],
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: const Text(
                        "Verifikasi",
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
