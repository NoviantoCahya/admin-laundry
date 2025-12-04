import 'package:flutter/material.dart';

class PesananAdminScreen extends StatefulWidget {
  const PesananAdminScreen({super.key});

  @override
  State<PesananAdminScreen> createState() => _PesananAdminScreenState();
}

class _PesananAdminScreenState extends State<PesananAdminScreen> {
  List<String> statusPesanan = [
    "Status Pesanan",
    "Status Pesanan",
    "Status Pesanan",
  ];

  void bukaDetail(int index) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Buka detail status ke-${index + 1}")),
    );
  }

  void simpanStatus() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Status pesanan berhasil disimpan")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F0FA),

      // ===========================
      //        APPBAR BIRU
      // ===========================
      appBar: AppBar(
        backgroundColor: Colors.blue,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Status Pesanan",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // LIST STATUS PESANAN
            Expanded(
              child: ListView.builder(
                itemCount: statusPesanan.length,
                itemBuilder: (context, index) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 15),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 16,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black87),
                      borderRadius: BorderRadius.circular(15),
                      color: Colors.white,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          statusPesanan[index],
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),

                        GestureDetector(
                          onTap: () => bukaDetail(index),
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

            // TOMBOL SIMPAN
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: simpanStatus,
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
