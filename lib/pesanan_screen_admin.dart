import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class PesananAdminScreen extends StatefulWidget {
  const PesananAdminScreen({super.key});

  @override
  State<PesananAdminScreen> createState() => _PesananAdminScreenState();
}

class _PesananAdminScreenState extends State<PesananAdminScreen> {
  final List<String> daftarStatus = [
    "Menunggu Konfirmasi",
    "Diproses",
    "Dikirim",
    "Selesai",
  ];

  void ubahStatus(String docId, String statusBaru) async {
    await FirebaseFirestore.instance.collection("pemesanan").doc(docId).update({
      "status": statusBaru,
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Status diperbarui menjadi: $statusBaru")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F0FA),
      appBar: AppBar(
        backgroundColor: Colors.blue,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Status Pesanan",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
      ),

      body: StreamBuilder(
        stream: FirebaseFirestore.instance
            .collection("pemesanan")
            .orderBy("tanggal", descending: true)
            .snapshots(),

        builder: (context, snapshot) {
          if (!snapshot.hasData)
            return const Center(child: CircularProgressIndicator());

          var data = snapshot.data!.docs;

          if (data.isEmpty)
            return const Center(child: Text("Belum ada pesanan"));

          return ListView.builder(
            padding: const EdgeInsets.all(20),
            itemCount: data.length,
            itemBuilder: (context, index) {
              final doc = data[index];
              final item = doc.data() as Map<String, dynamic>;

              return Container(
                margin: const EdgeInsets.only(bottom: 15),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.black54),
                  color: Colors.white,
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item["nama"] ?? "-",
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text("Telp: ${item['hp']}"),
                    Text("Alamat: ${item['alamat']}"),
                    const SizedBox(height: 10),

                    const Text(
                      "Status Pesanan:",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 6),

                    DropdownButtonFormField(
                      value: item["status"],
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                      ),
                      items: daftarStatus.map((status) {
                        return DropdownMenuItem(
                          value: status,
                          child: Text(status),
                        );
                      }).toList(),
                      onChanged: (value) {
                        ubahStatus(doc.id, value.toString());
                      },
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
