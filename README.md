# PandCraft – Website E-Commerce

PandCraft merupakan website e-commerce yang dikembangkan untuk mendukung kegiatan penjualan produk kerajinan tangan secara online. Website ini dirancang untuk memudahkan pembeli dalam melihat katalog produk, melakukan pemesanan, memilih metode pembayaran, serta memantau status pesanan.
Selain itu, PandCraft menyediakan fasilitas pengelolaan produk, pesanan, pembayaran, dan aktivitas penjualan bagi Admin dan Owner berdasarkan hak akses masing-masing.

## Fitur Website:

### 1. Pembeli
- Registrasi dan login akun.
- Melihat katalog dan detail produk.
- Mencari produk.
- Melakukan checkout dan pemesanan.
- Memilih metode pembayaran COD dan Transfer.
- Melihat status dan riwayat pesanan.

### 2. Admin
- Login dan logout.
- Mengakses dashboard admin.
- Melihat dan mengelola pesanan.
- Melihat detail transaksi.
- Memperbarui status pesanan.
- Mengelola status pembayaran.
- Melihat grafik penjualan.

### 3. Owner
- Login dan logout.
- Mengakses dashboard owner.
- Menambahkan produk.
- Mengubah informasi produk.
- Menghapus produk.
- Mengatur harga dan stok produk.
- Memantau pesanan dan pembayaran.
- Melihat riwayat penjualan.

## Implementasi Keamanan Sistem

PandCraft memperhatikan aspek keamanan sistem informasi melalui beberapa mekanisme berikut:

- **Authentication:** Verifikasi identitas pengguna melalui proses registrasi dan login serta password hashing.
- **Authorization:** Pembatasan hak akses berdasarkan tiga role, yaitu Pembeli, Admin, dan Owner menggunakan middleware.
- **Input Validation:** Validasi data yang dimasukkan pengguna sebelum diproses oleh sistem.
- **Session Management:** Pengelolaan session, regenerasi session setelah login, dan penghapusan session ketika logout.
- **File Upload Security:** Validasi MIME type dan isi file, pembatasan ukuran gambar maksimal 5 MB, serta penggunaan nama file acak.
- **Error Handling:** Penanganan halaman kesalahan 403, 404, 419, dan 500.

## Teknologi yang Digunakan

| Teknologi | Kegunaan |
|---|---|
| Laravel | Framework Backend |
| PHP | Bahasa Pemrograman Backend |
| MySQL | Sistem Basis Data |
| HTML | Struktur Halaman Website |
| CSS | Pengaturan Tampilan |
| JavaScript | Interaksi Website |
| Tailwind CSS | Framework CSS |
| XAMPP | Lingkungan Server Lokal |
| GitHub | Version Control dan Repository |

## Jenis Pengguna

PandCraft memiliki tiga jenis pengguna dengan hak akses yang berbeda:
1. **Pembeli**, pengguna yang melakukan aktivitas pembelian produk.
2. **Admin**, pengguna yang bertanggung jawab terhadap pengelolaan operasional pesanan dan pembayaran.
3. **Owner**, pengguna yang bertanggung jawab terhadap pengelolaan produk dan pemantauan aktivitas penjualan.

## Tujuan Pengembangan
Pengembangan website PandCraft bertujuan untuk menyediakan platform penjualan produk kerajinan tangan secara online dengan proses pengelolaan produk dan transaksi yang lebih terstruktur, serta menerapkan mekanisme keamanan untuk melindungi data dan membatasi akses pengguna sesuai kewenangannya.

## Informasi Proyek

**Nama Proyek:** PandCraft – Website E-Commerce

**Mata Kuliah:** Keamanan Sistem Informasi

**Program Studi:** Sistem Informasi

**Fakultas:** Ilmu Komputer

**Universitas:** Universitas Pembangunan Nasional "Veteran" Jawa Timur

**Tahun:** 2026

---

*PandCraft – Website E-Commerce untuk Mendukung Penjualan Produk Kerajinan Tangan.* 🌿
