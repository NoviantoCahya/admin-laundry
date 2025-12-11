import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class MengelolaPemesananScreenAdmin extends StatefulWidget {
  const MengelolaPemesananScreenAdmin({super.key});

  @override
  State<MengelolaPemesananScreenAdmin> createState() =>
      _MengelolaPemesananScreenAdminState();
}

class _MengelolaPemesananScreenAdminState
    extends State<MengelolaPemesananScreenAdmin> {
  // FORMAT RUPIAH
  String formatRupiah(dynamic number) {
    if (number == null) return "0";
    return number.toString().replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
      (Match m) => "${m[1]}.",
    );
  }

  // FUNGSI TAMBAH & EDIT PEMESANAN
  void bukaFormPemesanan({DocumentSnapshot? data}) {
    final nama = TextEditingController(text: data?['nama']);
    final hp = TextEditingController(text: data?['hp']);
    final alamat = TextEditingController(text: data?['alamat']);
    final catatan = TextEditingController(text: data?['catatan']);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(data == null ? "Tambah Pemesanan" : "Edit Pemesanan"),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: nama,
                decoration: const InputDecoration(labelText: "Nama"),
              ),
              TextField(
                controller: hp,
                decoration: const InputDecoration(labelText: "No.Telp"),
              ),
              TextField(
                controller: alamat,
                decoration: const InputDecoration(labelText: "Alamat"),
              ),
              TextField(
                controller: catatan,
                decoration: const InputDecoration(labelText: "Catatan"),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            child: const Text("Batal"),
            onPressed: () => Navigator.pop(context),
          ),

          ElevatedButton(
            child: const Text("Simpan"),
            onPressed: () async {
              if (nama.text.isEmpty || hp.text.isEmpty) return;

              if (data == null) {
                // TAMBAH BARU
                await FirebaseFirestore.instance.collection("pemesanan").add({
                  "nama": nama.text,
                  "hp": hp.text,
                  "alamat": alamat.text,
                  "catatan": catatan.text,
                  "tanggal": DateTime.now(),
                  "status": "Menunggu Konfirmasi", // STATUS DEFAULT
                });
              } else {
                // EDIT
                await FirebaseFirestore.instance
                    .collection("pemesanan")
                    .doc(data.id)
                    .update({
                      "nama": nama.text,
                      "hp": hp.text,
                      "alamat": alamat.text,
                      "catatan": catatan.text,
                    });
              }

              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }

  // HAPUS PEMESANAN
  void hapusPemesanan(String docID) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Hapus Pemesanan"),
        content: const Text("Yakin ingin menghapus pemesanan ini?"),
        actions: [
          TextButton(
            child: const Text("Batal"),
            onPressed: () => Navigator.pop(context),
          ),

          TextButton(
            child: const Text("Hapus", style: TextStyle(color: Colors.red)),
            onPressed: () async {
              await FirebaseFirestore.instance
                  .collection("pemesanan")
                  .doc(docID)
                  .delete();
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }

  // UI
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F0FA),
      appBar: AppBar(
        backgroundColor: Colors.blue,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back, color: Colors.white, size: 28),
        ),
        title: const Text(
          "Kelola Pemesanan",
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: StreamBuilder(
          stream: FirebaseFirestore.instance
              .collection("pemesanan")
              .orderBy("tanggal", descending: true)
              .snapshots(),

          builder: (context, snapshot) {
            if (!snapshot.hasData)
              return const Center(child: CircularProgressIndicator());

            var data = snapshot.data!.docs;

            if (data.isEmpty)
              return const Center(child: Text("Belum ada pemesanan"));

            return ListView.builder(
              itemCount: data.length,
              itemBuilder: (context, index) {
                final item = data[index].data() as Map<String, dynamic>;
                final docID = data[index].id;

                return Container(
                  padding: const EdgeInsets.all(16),
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),

                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // DETAIL
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item["nama"] ?? "-",
                              style: const TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text("No.Telp: ${item['hp']}"),
                            Text("Alamat: ${item['alamat']}"),
                            Text("Catatan: ${item['catatan']}"),
                            const SizedBox(height: 8),
                            Text(
                              "Status: ${item["status"]}",
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(width: 10),

                      InkWell(
                        onTap: () => bukaFormPemesanan(data: data[index]),
                        child: const Icon(Icons.edit, size: 22),
                      ),

                      const SizedBox(width: 12),

                      InkWell(
                        onTap: () => hapusPemesanan(docID),
                        child: const Icon(
                          Icons.delete,
                          color: Colors.red,
                          size: 22,
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
