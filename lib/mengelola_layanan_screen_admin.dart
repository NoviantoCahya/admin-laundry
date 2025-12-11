import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class MengelolaLayananScreenAdmin extends StatefulWidget {
  const MengelolaLayananScreenAdmin({super.key});

  @override
  State<MengelolaLayananScreenAdmin> createState() =>
      _MengelolaLayananScreenAdminState();
}

class _MengelolaLayananScreenAdminState
    extends State<MengelolaLayananScreenAdmin> {
  List<Map<String, dynamic>> daftarLayanan = [];

  /// FORMAT RUPIAH
  String formatRupiah(dynamic number) {
    if (number == null) return "0";
    return number.toString().replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
      (Match m) => "${m[1]}.",
    );
  }

  /// LOAD DATA FIRESTORE
  void loadLayanan() async {
    try {
      FirebaseFirestore firestore = FirebaseFirestore.instance;
      final snapshot = await firestore.collection("layanan").get();

      daftarLayanan = snapshot.docs.map((doc) {
        return {
          "id": doc.id,
          "nama": doc["nama"],
          "hargaMin": doc["hargaMin"],
          "hargaMax": doc["hargaMax"],
          "satuan": doc["satuan"],
        };
      }).toList();

      setState(() {});
    } catch (e) {
      print("Error load layanan: $e");
    }
  }

  @override
  void initState() {
    super.initState();
    loadLayanan();
  }

  /// FORM TAMBAH / EDIT
  void bukaFormLayanan({
    required bool isEdit,
    Map<String, dynamic>? data,
    int? index,
  }) {
    final TextEditingController nama = TextEditingController(
      text: data?["nama"] ?? "",
    );

    final TextEditingController hargaMin = TextEditingController(
      text: data?["hargaMin"]?.toString() ?? "",
    );

    final TextEditingController hargaMax = TextEditingController(
      text: data?["hargaMax"]?.toString() ?? "",
    );

    String satuan = data?["satuan"] ?? "kg";

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(isEdit ? "Edit Layanan" : "Tambah Layanan"),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextField(
                  controller: nama,
                  decoration: const InputDecoration(labelText: "Nama Layanan"),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: hargaMin,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: "Harga Minimum"),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: hargaMax,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: "Harga Maksimum (opsional)",
                  ),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField(
                  value: satuan,
                  items: const [
                    DropdownMenuItem(value: "kg", child: Text("KG")),
                    DropdownMenuItem(value: "pasang", child: Text("Pasang")),
                    DropdownMenuItem(value: "buah", child: Text("Buah")),
                  ],
                  onChanged: (v) => satuan = v!,
                  decoration: const InputDecoration(labelText: "Satuan"),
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
              onPressed: () {
                if (nama.text.isEmpty || hargaMin.text.isEmpty) return;

                final item = {
                  "nama": nama.text,
                  "hargaMin": int.parse(hargaMin.text),
                  "hargaMax": hargaMax.text.isEmpty
                      ? null
                      : int.parse(hargaMax.text),
                  "satuan": satuan,
                };

                if (isEdit) {
                  daftarLayanan[index!] = item;
                } else {
                  daftarLayanan.add(item);
                }

                setState(() {});
                Navigator.pop(context);
              },
            ),
          ],
        );
      },
    );
  }

  /// HAPUS LAYANAN DI LIST & FIRESTORE
  void hapusLayanan(int index) async {
    String docId = daftarLayanan[index]["nama"]
        .toString()
        .toLowerCase()
        .replaceAll(" ", "_")
        .replaceAll("/", "_");

    await FirebaseFirestore.instance.collection("layanan").doc(docId).delete();

    setState(() {
      daftarLayanan.removeAt(index);
    });
  }

  /// SIMPAN (ANTI DUPLIKAT)
  void simpan() async {
    try {
      FirebaseFirestore firestore = FirebaseFirestore.instance;

      for (var item in daftarLayanan) {
        // Buat ID unik berdasarkan nama layanan
        String docId = item["nama"]
            .toString()
            .toLowerCase()
            .replaceAll(" ", "_")
            .replaceAll("/", "_");

        await firestore.collection("layanan").doc(docId).set({
          "nama": item["nama"],
          "hargaMin": item["hargaMin"],
          "hargaMax": item["hargaMax"],
          "satuan": item["satuan"],
        });
      }

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Data layanan berhasil disimpan")),
      );
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Gagal menyimpan: $e")));
    }
  }

  /// ============================ UI ============================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F0FA),
      body: Column(
        children: [
          // HEADER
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

          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
              child: Column(
                children: [
                  // TOMBOL TAMBAH
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () => bukaFormLayanan(isEdit: false),
                      icon: const Icon(Icons.add),
                      label: const Text("Tambah Layanan & Harga"),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  // LIST LAYANAN
                  Expanded(
                    child: ListView.builder(
                      itemCount: daftarLayanan.length,
                      itemBuilder: (context, index) {
                        final item = daftarLayanan[index];

                        String hargaTampil = item["hargaMax"] == null
                            ? "Rp ${formatRupiah(item["hargaMin"])}/${item["satuan"]}"
                            : "Rp ${formatRupiah(item["hargaMin"])} - ${formatRupiah(item["hargaMax"])}/${item["satuan"]}";

                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 16,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.black54),
                            borderRadius: BorderRadius.circular(12),
                            color: Colors.white,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  "${item["nama"]}\n$hargaTampil",
                                  style: const TextStyle(fontSize: 16),
                                ),
                              ),

                              // EDIT
                              InkWell(
                                onTap: () {
                                  bukaFormLayanan(
                                    isEdit: true,
                                    data: item,
                                    index: index,
                                  );
                                },
                                child: const Icon(Icons.edit, size: 20),
                              ),

                              const SizedBox(width: 15),

                              // HAPUS
                              InkWell(
                                onTap: () {
                                  showDialog(
                                    context: context,
                                    builder: (_) => AlertDialog(
                                      title: const Text("Hapus Layanan"),
                                      content: const Text(
                                        "Apakah yakin ingin menghapus layanan ini?",
                                      ),
                                      actions: [
                                        TextButton(
                                          child: const Text("Batal"),
                                          onPressed: () =>
                                              Navigator.pop(context),
                                        ),
                                        TextButton(
                                          child: const Text(
                                            "Hapus",
                                            style: TextStyle(color: Colors.red),
                                          ),
                                          onPressed: () {
                                            hapusLayanan(index);
                                            Navigator.pop(context);
                                          },
                                        ),
                                      ],
                                    ),
                                  );
                                },
                                child: const Icon(
                                  Icons.close,
                                  size: 20,
                                  color: Colors.red,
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
