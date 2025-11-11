# - Arena Hobby Shop -
Muhammad Hafiz Hanan - 2406437994
Pemrograman Berbasis Platform - Kelas B

# Tugas 7: Elemen Dasar Flutter

## 1. Apa itu widget tree pada Flutter dan bagaimana hubungan `parent-child` bekerja antar widget?
Widget tree adalah struktur hierarki dari widget di Flutter yang menentukan bagaimana widget saling berhubungan.  
Parent (induk) adalah widget yang menampung widget lain, sedangkan child (anak) adalah widget di dalamnya.  
Contohnya, `Scaffold` adalah parent yang memiliki `AppBar` dan `Body` sebagai child.

---

## 2. Widget yang digunakan dan fungsinya
- `MaterialApp`: Root aplikasi, menyediakan tema dan struktur Material Design.  
- `Scaffold`: Menyediakan struktur dasar halaman (AppBar dan Body).  
- `AppBar`: Menampilkan judul halaman.  
- `Text`: Menampilkan teks statis.  
- `Row` dan `Column`: Menyusun elemen horizontal dan vertikal.  
- `Card`: Menampilkan elemen dalam bentuk kartu dengan shadow.  
- `GridView.count`: Membuat tampilan grid.  
- `Icon`: Menampilkan ikon.  
- `InkWell`: Area klik dengan efek sentuh.  
- `SnackBar`: Pesan notifikasi sementara.  

---

## 3. Fungsi dari `MaterialApp`
`MaterialApp` digunakan sebagai widget root dari aplikasi Flutter berbasis Material Design. Ia mengatur tema, warna, route, dan navigasi aplikasi. Hampir semua aplikasi Flutter modern memakai ini karena kemudahan integrasi desain.

---

## 4. Perbedaan `StatelessWidget` dan `StatefulWidget`
- `StatelessWidget`: Tidak memiliki data yang berubah, tampilannya tetap (contoh: ikon atau teks statis).  
- `StatefulWidget`: Memiliki data dinamis dan dapat berubah saat runtime dengan `setState()`.  
Gunakan StatefulWidget jika ingin ada perubahan pada tampilan ketika pengguna berinteraksi.

---

## 5. Apa itu `BuildContext` dan mengapa penting di Flutter?
`BuildContext` adalah objek yang menyimpan lokasi widget di widget tree.  
Digunakan untuk mengakses parent widget, tema, navigator, dan scaffold.  
Sangat penting karena banyak fungsi seperti `ScaffoldMessenger.of(context)` membutuhkannya.

---

## 6. Konsep `Hot Reload` dan `Hot Restart`
- **Hot Reload**: Memperbarui tampilan aplikasi tanpa kehilangan state (lebih cepat untuk pengujian UI).  
- **Hot Restart**: Menjalankan ulang seluruh aplikasi dari awal, menghapus state sebelumnya.  
Perbedaannya: Hot Reload mempertahankan data, sedangkan Hot Restart memulai ulang semuanya.

(------------------------------------------------------)

# Tugas 8: Flutter Navigation, Layouts, Forms, and Input Elements

## 1. Perbedaan antara `Navigator.push()` dan `Navigator.pushReplacement()`

### - `Navigator.push()`
`Navigator.push()` digunakan untuk **menambahkan halaman baru di atas halaman sebelumnya** di stack navigasi.  Halaman lama **tidak hilang**, sehingga pengguna masih bisa menekan tombol **Back** untuk kembali ke halaman sebelumnya.

**Contoh penggunaannya di aplikasi:**
```dart
Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => const ProductFormPage()),
);
```
Digunakan saat pengguna menekan tombol **“Create Product”** di halaman utama,  karena pengguna diharapkan untuk **bisa kembali** ke halaman utama setelah selesai mengisi form.

---

### - `Navigator.pushReplacement()`
`Navigator.pushReplacement()` digunakan untuk **mengganti halaman saat ini dengan halaman baru**,  sehingga halaman sebelumnya yang **dihapus dari stack** dan tidak bisa kembali lagi menggunakan tombol Back.

**Contoh penggunaannya di aplikasi:**
```dart
Navigator.pushReplacement(
  context,
  MaterialPageRoute(builder: (context) => MyHomePage()),
);
```
Digunakan pada navigasi dari **Drawer** (misalnya dari halaman form ke halaman utama).  Hal ini berguna untuk mencegah tumpukan halaman bertambah banyak saat pengguna berpindah antarhalaman melalui Drawer.

---

## 2. Memanfaatkan Hierarchy Widget Seperti Scaffold, AppBar, Drawer

### - `Scaffold`
`Scaffold` ini menjadi **rangka utama (kerangka struktur)** untuk setiap halaman di aplikasi Flutter.  
Semua komponen penting seperti `AppBar`, `Drawer`, dan `Body` didefinisikan di dalam `Scaffold`.  
Dengan ini, setiap halaman memiliki struktur visual yang **konsisten**.

### - `AppBar`
`AppBar` berfungsi sebagai **bagian header halaman**, berisi judul aplikasi dan warna yang seragam.  
Di aplikasi ini, semua halaman toko menggunakan `AppBar` dengan **warna merah** untuk menjaga identitas visual toko.

### - `Drawer`
`Drawer` berfungsi sebagai **navigasi samping** yang mudah diakses di seluruh halaman.  
Aplikasi memiliki dua opsi di Drawer:
- **Halaman Utama**
- **Tambah Produk**

**Contoh struktur Scaffold di aplikasi:**
```dart
return Scaffold(
  appBar: AppBar(
    title: const Text(
      'Arena Hobby Shop',
      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
    ),
    backgroundColor: Colors.red,
  ),
  drawer: const LeftDrawer(),
  body: ...
);
```
Dengan memanfaatkan ketiga widget ini secara berurutan, setiap halaman toko memiliki tampilan dan tata letak yang seragam, sehingga pengalaman pengguna terasa konsisten dan profesional.

---

## 3. Kelebihan Menggunakan Layout Widget Seperti Padding, SingleChildScrollView, dan ListView

### - `Padding`
`Padding` digunakan untuk memberi jarak antar elemen agar tidak terlalu rapat.  Hal ini membuat tampilan form lebih **terstruktur dan nyaman dilihat**.

**Contoh:**
```dart
Padding(
  padding: const EdgeInsets.all(8.0),
  child: TextFormField(
    decoration: InputDecoration(
      hintText: "Nama Produk",
      labelText: "Nama Produk",
      border: OutlineInputBorder(),
    ),
  ),
);
```

### - `SingleChildScrollView`
`SingleChildScrollView` memungkinkan seluruh isi form di-scroll secara vertikal.  Hal ini penting agar form tetap bisa diakses walaupun panjang atau saat keyboard muncul di layar kecil.

**Contoh:**
```dart
Form(
  key: _formKey,
  child: SingleChildScrollView(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [...],
    ),
  ),
);
```

### - `ListView`
`ListView` biasa digunakan ketika ada **daftar elemen dinamis** (seeprti daftar produk).  Memang belum digunakan pada tugas kali ini, tapi `ListView` akan bermanfaat untuk menampilkan semua produk pada tahap tugas berikutnya.

Penggunaan ketiga layout widget ini memberikan **responsivitas dan keteraturan**, untuk memastikan tampilan form tetap nyaman di berbagai ukuran layar.

---

## 4. Bagaimana Cara Menyesuaikan Warna Tema untuk Identitas Visual Toko?

Agar aplikasi **memiliki identitas visual yang konsisten dengan brand toko**, saya menggunakan tema warna merah dan putih, yang mencerminkan semangat dan energi khas **Arena Hobby Shop**.

**Implementasi di `main.dart`:**
```dart
theme: ThemeData(
  colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.red)
      .copyWith(secondary: Colors.blueAccent[400]),
),
```

Selain itu:
- **AppBar** berwarna merah (`backgroundColor: Colors.red`)  
- **Drawer header** juga berwarna merah agar serasi  
- **Tombol utama (All/My/Create Product)** menggunakan warna berbeda (biru, hijau, merah) agar intuitif dan mudah dikenali.

Dengan penerapan warna yang konsisten di seluruh aplikasi, pengguna dapat langsung mengenali nuansa visual “Arena Hobby Shop” sebagai brand yang dinamis dan sporty abiss.
