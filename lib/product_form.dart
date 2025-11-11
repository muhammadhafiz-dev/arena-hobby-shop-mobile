import 'package:flutter/material.dart';
import 'package:arena_hobby_shop/widgets/left_drawer.dart';

class ProductFormPage extends StatefulWidget {
  const ProductFormPage({super.key});

  @override
  State<ProductFormPage> createState() => _ProductFormPageState();
}

class _ProductFormPageState extends State<ProductFormPage> {
  final _formKey = GlobalKey<FormState>(); // Kunci form
  String _name = ""; // Input nama
  double _price = 0; // Input harga
  String _description = ""; // Input deskripsi
  String _thumbnail = ""; // URL gambar produk
  String _category = "Koleksi"; // Kategori default
  bool _isFeatured = false; // Produk unggulan default

  // Daftar kategori dropdown
  final List<String> _categories = [
    "Koleksi",
    "Mainan",
    "Bola",
    "Jersey",
    "Sepatu"
  ];

  @override
  Widget build(BuildContext context) {
    // Scaffold menyediakan struktur halaman form
    return Scaffold(
      appBar: AppBar(
        title: const Center(child: Text("Tambah Produk Baru")),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),

      // Drawer di sisi kiri
      drawer: const LeftDrawer(),

      // Form input
      body: Form(
        key: _formKey, // Menyimpan state form
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // === Input Nama Produk ===
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  decoration: InputDecoration(
                    hintText: "Nama Produk",
                    labelText: "Nama Produk",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                  ),
                  onChanged: (value) => setState(() => _name = value),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Nama produk tidak boleh kosong!";
                    } else if (value.length < 3) {
                      return "Nama minimal 3 karakter!";
                    }
                    return null;
                  },
                ),
              ),

              // === Input Harga Produk ===
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    hintText: "Harga Produk",
                    labelText: "Harga Produk",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                  ),
                  onChanged: (value) =>
                      setState(() => _price = double.tryParse(value) ?? 0),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Harga tidak boleh kosong!";
                    }
                    final parsed = double.tryParse(value);
                    if (parsed == null || parsed <= 0) {
                      return "Masukkan angka positif!";
                    }
                    return null;
                  },
                ),
              ),

              // === Input Deskripsi Produk ===
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  maxLines: 4,
                  decoration: InputDecoration(
                    hintText: "Deskripsi Produk",
                    labelText: "Deskripsi Produk",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                  ),
                  onChanged: (value) => setState(() => _description = value),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Deskripsi tidak boleh kosong!";
                    }
                    return null;
                  },
                ),
              ),

              // === Dropdown Kategori Produk ===
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: DropdownButtonFormField<String>(
                  decoration: InputDecoration(
                    labelText: "Kategori Produk",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                  ),
                  value: _category,
                  items: _categories
                      .map((cat) => DropdownMenuItem(
                            value: cat,
                            child: Text(cat),
                          ))
                      .toList(),
                  onChanged: (newValue) =>
                      setState(() => _category = newValue!),
                ),
              ),

              // === Input URL Gambar Produk ===
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  decoration: InputDecoration(
                    hintText: "URL Gambar Produk",
                    labelText: "URL Thumbnail",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                  ),
                  onChanged: (value) => setState(() => _thumbnail = value),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "URL tidak boleh kosong!";
                    } else if (!Uri.tryParse(value)!.isAbsolute) {
                      return "Masukkan URL valid!";
                    }
                    return null;
                  },
                ),
              ),

              // === Switch Produk Unggulan ===
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: SwitchListTile(
                  title: const Text("Tandai sebagai Produk Unggulan"),
                  value: _isFeatured,
                  onChanged: (value) => setState(() => _isFeatured = value),
                ),
              ),

              // === Tombol Simpan ===
              Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton(
                    style: ButtonStyle(
                        backgroundColor:
                            MaterialStateProperty.all(Colors.red)),
                    onPressed: () {
                      // Validasi form sebelum menampilkan dialog
                      if (_formKey.currentState!.validate()) {
                        showDialog(
                          context: context,
                          builder: (context) {
                            // Menampilkan data hasil input
                            return AlertDialog(
                              title:
                                  const Text('Produk berhasil ditambahkan!'),
                              content: SingleChildScrollView(
                                child: ListBody(
                                  children: [
                                    Text("Nama: $_name"),
                                    Text("Harga: $_price"),
                                    Text("Deskripsi: $_description"),
                                    Text("Kategori: $_category"),
                                    Text("URL: $_thumbnail"),
                                    Text(_isFeatured
                                        ? "Unggulan: Ya"
                                        : "Unggulan: Tidak"),
                                  ],
                                ),
                              ),
                              actions: [
                                TextButton(
                                  child: const Text("OK"),
                                  onPressed: () {
                                    // Menutup dialog & reset form
                                    Navigator.pop(context);
                                    _formKey.currentState!.reset();
                                  },
                                ),
                              ],
                            );
                          },
                        );
                      }
                    },
                    child: const Text(
                      "Save",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
