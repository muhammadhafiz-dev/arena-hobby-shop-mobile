# - Arena Hobby Shop -
Muhammad Hafiz Hanan - 2406437994 - Kelas B

## Tugas 7 Pemrograman Berbasis Platform

## 1. Apa itu widget tree pada Flutter dan bagaimana hubungan parent-child bekerja antar widget?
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

## 3. Fungsi dari MaterialApp
`MaterialApp` digunakan sebagai widget root dari aplikasi Flutter berbasis Material Design. Ia mengatur tema, warna, route, dan navigasi aplikasi. Hampir semua aplikasi Flutter modern memakai ini karena kemudahan integrasi desain.

---

## 4. Perbedaan StatelessWidget dan StatefulWidget
- `StatelessWidget`: Tidak memiliki data yang berubah, tampilannya tetap (contoh: ikon atau teks statis).  
- `StatefulWidget`: Memiliki data dinamis dan dapat berubah saat runtime dengan `setState()`.  
Gunakan StatefulWidget jika ingin ada perubahan pada tampilan ketika pengguna berinteraksi.

---

## 5. Apa itu BuildContext dan mengapa penting di Flutter?
`BuildContext` adalah objek yang menyimpan lokasi widget di widget tree.  
Digunakan untuk mengakses parent widget, tema, navigator, dan scaffold.  
Sangat penting karena banyak fungsi seperti `ScaffoldMessenger.of(context)` membutuhkannya.

---

## 6. Konsep Hot Reload dan Hot Restart
- **Hot Reload**: Memperbarui tampilan aplikasi tanpa kehilangan state (lebih cepat untuk pengujian UI).  
- **Hot Restart**: Menjalankan ulang seluruh aplikasi dari awal, menghapus state sebelumnya.  
Perbedaannya: Hot Reload mempertahankan data, sedangkan Hot Restart memulai ulang semuanya.
