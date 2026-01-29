import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'globals.dart';
import 'laptop.dart';

class EntriLaptop extends StatefulWidget {
  final Laptop? data;
  const EntriLaptop({super.key, this.data});

  @override
  State<EntriLaptop> createState() => _EntriLaptopState();
}

class _EntriLaptopState extends State<EntriLaptop> {
  final formKey = GlobalKey<FormState>();
  final idC = TextEditingController();
  final namaC = TextEditingController();
  final hargaC = TextEditingController();
  final stokC = TextEditingController();
  final fotoC = TextEditingController();

  final List<String> fotoList = [
    "acer.png",
    "hp.png",
    "beat.png",
    "genio.png",
    "pcx_160.png",
    "revo.png",
    "scoopy.png",
    "stylo_160.png",
    "supra_x_125_fi.png",
    "vario_125.png",
  ];

  @override
  void initState() {
    super.initState();
    if (widget.data != null) {
      idC.text = widget.data!.id;
      namaC.text = widget.data!.nama;
      hargaC.text = widget.data!.harga.toString();
      stokC.text = widget.data!.stok.toString();
      fotoC.text = widget.data!.foto;
    } else {
      generateIdLaptop();
    }
  }

  Future<void> generateIdLaptop() async {
    try {
      final res = await http.get(Uri.parse("$baseUrl?op=list"));
      if (res.statusCode == 200) {
        final List json = jsonDecode(res.body);
        final nextNumber = json.length + 1;
        final formatted = nextNumber.toString().padLeft(3, '0');
        idC.text = "H$formatted";
      }
    } catch (e) {
      print("Gagal generate ID: $e");
      idC.text = "H999";
    }
  }

  Future<void> simpan() async {
    final body = {
      'kd_laptop': idC.text,
      'nama': namaC.text,
      'harga': hargaC.text,
      'stok': stokC.text,
      'foto': fotoC.text,
    };
    final op = widget.data == null ? 'insert' : 'update';
    print("Kirim ke PHP: $body");

    try {
      final res = await http.post(Uri.parse("$baseUrl?op=$op"), body: body);
      print("Respons dari PHP: ${res.body}");
      Navigator.pop(context);
    } catch (e) {
      print("Gagal kirim data: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromRGBO(79, 77, 77, 1),
        title: Text(widget.data == null ? "Tambah Laptop" : "Edit Laptop"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: idC,
                decoration: const InputDecoration(labelText: "Kode Laptop"),
                readOnly: true,
              ),
              TextFormField(
                controller: namaC,
                decoration: const InputDecoration(labelText: "Nama Laptop"),
                validator: (val) => val == null || val.isEmpty
                    ? "Nama Laptop wajib diisi"
                    : null,
              ),
              TextFormField(
                controller: hargaC,
                decoration: const InputDecoration(labelText: "harga"),
                validator: (val) =>
                    val == null || val.isEmpty ? "Harga wajib diisi" : null,
              ),
              TextFormField(
                controller: stokC,
                decoration: const InputDecoration(labelText: "Stok"),
                keyboardType: TextInputType.number,
                validator: (val) =>
                    val == null || val.isEmpty ? "Stok wajib diisi" : null,
              ),
              DropdownButtonFormField<String>(
                value: fotoC.text.isNotEmpty ? fotoC.text : null,
                items: fotoList
                    .map((f) => DropdownMenuItem(value: f, child: Text(f)))
                    .toList(),
                onChanged: (val) => setState(() => fotoC.text = val ?? ''),
                decoration: const InputDecoration(
                  labelText: "Pilih Foto Laptop",
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                label: const Text("Simpan"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 88, 91, 89),
                ),
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    simpan();
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
