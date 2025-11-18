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

(------------------------------------------------------)

# Tugas 9: Integrasi Layanan Web Django dengan Aplikasi Flutter

## 1. Mengapa kita perlu membuat model Dart saat mengambil/mengirim data JSON?

## Kenapa harus pakai model Dart?
Saat menerima JSON dari Django, jauh lebih aman dan konsisten menggunakan **model Dart** daripada langsung memakai `Map<String, dynamic>`.

### - Type Safety  
Dengan model, setiap field memiliki tipe data jelas:
- `price` → `int`  
- `isFeatured` → `bool`  
- `createdAt` → `DateTime`  

Jika langsung pakai Map dan tipe salah → aplikasi bisa crash.

### - Null-Safety  
Model bisa memberikan default value dan mencegah error seperti:
```
null is not a subtype of type 'int'
```

### - Maintainability  
Tanpa model:
- kamu harus menulis string key berkali-kali
- satu typo bisa merusak parsing JSON

Dengan model:
```dart
product.name;
product.price;
```
Lebih bersih, mudah dipahami, dan mudah dirawat.

### - Autocomplete  
IDE seperti VSCode/Android Studio akan membantu deteksi error lebih cepat.

---

## 2. Fungsi package `http` dan `CookieRequest`

## `http`
Digunakan untuk:
- GET, POST, PUT, DELETE  
Tetapi **tidak menyimpan cookie**, sehingga **tidak bisa login ke Django yang memakai session auth**.

## `CookieRequest`
Bagian dari `pbp_django_auth`, fungsinya:
- login dan menyimpan cookie Django
- postJson
- get
- logout  
Semua request otomatis memakai cookie yang benar.

## Perbedaan utama
| Fitur | http | CookieRequest |
|------|------|----------------|
| Simpan cookie | ❌ | ✔ |
| Bisa login Django | ❌ | ✔ |
| Untuk API publik | ✔ | ❌ |
| Untuk Django session auth | ❌ | ✔ |

---

## 3. Mengapa instance CookieRequest harus dibagikan ke semua komponen Flutter?

### - Menjaga session login tetap konsisten  
Jika halaman memakai instance CookieRequest berbeda → Django menganggap user belum login.

### - Cookie harus sama di semua request  
List produk, tambah produk, logout → semua butuh session yang sama.

### - Menghindari passing parameter manual antar widget  
Provider membuat CookieRequest bisa digunakan di seluruh aplikasi dengan:
```dart
final request = context.watch<CookieRequest>();
```

### - Menjaga state logged-in  
Semua widget tau status login user tanpa refresh manual.

---

## 4. Konfigurasi konektivitas Flutter ↔ Django

## - ALLOWED_HOSTS
Flutter Web → `localhost`  
Flutter Emulator → `10.0.2.2`

Jika tidak:
```
Invalid HTTP_HOST header
```

## - CORS (untuk Flutter Web)
Jika salah → error:
```
CORS policy blocked request
```

## - Cookie SameSite
Agar Django mau mengirim session cookie ke Flutter Web/Emulator.

## - Android Internet Permission
Tambahkan pada `AndroidManifest.xml`:
```xml
<uses-permission android:name="android.permission.INTERNET"/>
```

Jika tidak → **tidak bisa request sama sekali**.

---

## 5. Mekanisme pengiriman data dari input Flutter → Django → kembali ke Flutter

## - User mengisi form
Semua input disimpan ke variabel:
```dart
_name, _price, _description, _category, _thumbnail
```

## - Flutter mengirim POST JSON
```dart
request.postJson("http://localhost:8000/create-flutter/", jsonEncode({...}))
```

## - Django menerima JSON
`create_product_flutter`:
- validasi
- ubah ke model Product
- simpan dengan `.save()`

## - Django mengirim response JSON
```json
{ "status": "success", "product_id": "..." }
```

### - Flutter menampilkan snackbar
### - Flutter memanggil API `/json/` untuk load ulang data
### - JSON diparse dengan model Dart → ProductEntry
### - Ditampilkan di ListView dalam UI

---

## 6. Mekanisme autentikasi login → register → logout

## REGISTER
1. Flutter kirim JSON → username, password1, password2  
2. Django cek validasi  
3. Django buat user  
4. Flutter tampilkan pesan berhasil

## LOGIN
1. Flutter:
```dart
request.login("http://localhost:8000/auth/login/")
```
2. Django:
   - validasi user
   - membuat session
   - mengirim cookie
3. CookieRequest menyimpan cookie  
4. Redirect ke HomePage

## LOGOUT
1. Flutter:
```dart
request.logout("http://localhost:8000/auth/logout/")
```
2. Django hapus session  
3. Flutter redirect ke LoginPage  

---

# 7. Implementasi checklist (step-by-step)

## - Step 1 — Setup Django
- Buat model Product  
- Buat views JSON  
- Implementasi create_product_flutter  
- Tambah proxy-image agar gambar aman diload

## - Step 2 — Setup Autentikasi Django
- Login  
- Register  
- Logout  
- Semua berbasis JSON agar Flutter mudah konsumsi

## - Step 3 — Setup Flutter Project
- Install provider  
- Install pbp_django_auth  
- Buat CookieRequest di main.dart

## - Step 4 — Membuat Model Dart
- Ambil JSON dari Django  
- Buat `ProductEntry` dengan parsing lengkap

## - Step 5 — Product List Page
- Fetch ke `/json/`  
- Parse ke `List<ProductEntry>`  
- Tampilkan menggunakan `ProductEntryCard`

## - Step 6 — Product Form Page
- Form lengkap dengan validasi  
- POST JSON → Django  
- Redirect ke home

## - Step 7 — Drawer Navigation
Semua navigasi sudah memakai push/pushReplacement.

## - Step 8 — Debugging
- Fix infinite loading  
- Fix image error  
- Fix int/double mismatch  
- Fix endpoint URL emulator vs localhost  
- Fix missing fields saat create product  

