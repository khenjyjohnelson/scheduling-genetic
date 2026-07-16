# BUKU PANDUAN PENGGUNAAN & DOKUMENTASI SISTEM (SUMBER SKRIPSI)
**Sistem Informasi Berbasis Omnitags Framework & Optimasi Penjadwalan Menggunakan Algoritma Genetika**

---

## BAB 1: PENDAHULUAN

### 1.1 Latar Belakang
Pengembangan aplikasi web seringkali memakan waktu lama, terutama jika pengembang harus membangun struktur *database*, *routing*, dan logika *Create, Read, Update, Delete* (CRUD) dari awal untuk setiap proyek baru. Duplikasi kode (*copy-paste*) antar proyek dapat menimbulkan inkonsistensi dan kesulitan pemeliharaan sistem. 

Untuk mengatasi hal tersebut, dikembangkanlah **Omnitags**, sebuah *Object-Relational Mapping* (ORM) yang dibangun kustom di atas kerangka kerja (framework) CodeIgniter 3. Omnitags hadir dengan pendekatan berbasis *branch* (Git) dan integrasi skema dinamis melalui file JSON (*Postman Environment*). Dengan arsitektur ini, pengembangan sistem informasi berbagai bidang (seperti inventori, platform e-learning, sistem reservasi hotel, hingga sistem penjadwalan akademik) dapat dilakukan dengan sangat cepat (*rapid prototyping*) dan terpusat pada satu basis kode (codebase) utama.

### 1.2 Tujuan Sistem
1. Mempercepat proses pembangunan aplikasi web dengan menyederhanakan manajemen basis data dan *routing*.
2. Memfasilitasi pengembangan banyak aplikasi dari satu repositori menggunakan strategi manajemen *branch* Git.
3. Menyediakan kerangka kerja *backend* yang dapat berintegrasi dengan mulus dengan bahasa pemrograman lain (seperti Python/Flask) untuk menangani komputasi tingkat tinggi, seperti optimasi penjadwalan menggunakan Algoritma Genetika.

---

## BAB 2: ARSITEKTUR SISTEM

### 2.1 Konsep Omnitags dan MVC
Sistem ini menggunakan arsitektur perangkat lunak *Model-View-Controller* (MVC) yang diwarisi dari CodeIgniter 3. Namun, Omnitags memodifikasi cara kerja MVC tradisional:
- **Konfigurasi Eksternal**: Skema database, penamaan form input, variabel sesi (session), dan alias URL tidak ditulis secara permanen (*hard-coded*) di dalam kode PHP. Data tersebut diambil dan di-parsing secara dinamis dari file eksternal `app.postman_environment.json`.
- **Dynamic Controller**: File inti seperti `OmnitagsController.php` membaca file JSON tersebut pada fungsi `declarew()` dan membangun variabel dinamis. Hal ini memungkinkan satu *controller* menangani berbagai jenis tabel tanpa harus membuat *controller* baru untuk setiap entitas.

### 2.2 Arsitektur Topologi
```text
┌──────────────────────────────────────────────────────────┐
│ [ POSTMAN ENVIRONMENT JSON ]  (Definisi Skema & Alias)   │
└─────────────────────────┬────────────────────────────────┘
                          │ (Parsing saat inisialisasi)
                          ▼
┌──────────────────────────────────────────────────────────┐
│                     OMNITAGS CORE                        │
│                                                          │
│  [ Controllers ]  ◀──▶  [ Models (ORM) ]  ◀──▶ [ Views ] │
│  (Mengelola HTTP)       (Query Builder)        (UI/UX)   │
└─────────────────────────┬────────────────────────────────┘
                          │ (Query Database)
                          ▼
┌──────────────────────────────────────────────────────────┐
│              MYSQL / MARIADB DATABASE                    │
└──────────────────────────────────────────────────────────┘
```

---

## BAB 3: SISTEM PENJADWALAN MENGGUNAKAN ALGORITMA GENETIKA

Salah satu implementasi tingkat lanjut yang diintegrasikan dengan Omnitags adalah Sistem Penjadwalan Universitas. Karena kombinasi penyusunan jadwal yang sangat besar (*NP-Hard problem*), komputasi ditangani oleh *engine* **Flask (Python)** menggunakan **Algoritma Genetika (Genetic Algorithm)**.

### 3.1 Representasi Kromosom
Dalam algoritma genetika, setiap solusi yang mungkin disebut Kromosom. Pada sistem ini, satu Kromosom mewakili **satu set jadwal kuliah penuh** untuk satu semester. Setiap "gen" di dalam kromosom merepresentasikan satu sesi perkuliahan (Mata Kuliah) yang dipetakan ke dalam:
- Ruangan (`room_id`)
- Hari (`day_of_week`)
- Jam/Alokasi Waktu (`start_allocation`)

### 3.2 Fungsi Evaluasi (*Fitness Function*)
Fungsi *fitness* digunakan untuk menilai seberapa baik sebuah kromosom (jadwal). Sistem ini menggunakan mekanisme **Penalti**. Jadwal yang sempurna memiliki nilai *fitness* = 0. Setiap terjadinya pelanggaran aturan (bentrokan), nilai *fitness* akan dikurangi (misal dikurangi 200 poin).
Kondisi penalti meliputi:
1. **Dosen Bentrok**: Satu dosen mengajar di dua kelas berbeda pada waktu yang sama.
2. **Ruangan Bentrok**: Dua kelas menggunakan satu ruangan di waktu yang sama.
3. **Kapasitas Kurang**: Kapasitas ruangan lebih kecil dari jumlah mahasiswa terdaftar.
4. **Tipe Ruangan Tidak Sesuai**: Mata kuliah praktek (lab) ditempatkan di kelas reguler.

### 3.3 Operator Genetika
- **Selection (Seleksi)**: Menggunakan metode *Tournament Selection* (memilih k=3 kandidat secara acak dan mengambil jadwal terbaik) untuk menjadi induk.
- **Crossover (Persilangan)**: Menggunakan metode *Single-point crossover*, di mana jadwal dari dua induk dipotong pada titik tertentu dan ditukar untuk menghasilkan anak (jadwal baru).
- **Mutation (Mutasi)**: Dengan probabilitas tertentu (*Mutation Rate*, misal 12%), sebuah gen (sesi kelas) pada kromosom akan dipindahkan secara acak ke ruangan/waktu lain untuk menghindari solusi yang stagnan (*local optimum*).
- **Elitism**: Mempertahankan jadwal-jadwal terbaik (misal 5 jadwal dengan nilai tertinggi) langsung ke generasi berikutnya tanpa diubah.

### 3.4 Alur Eksekusi Optimasi (Flask -> CodeIgniter)
1. **Trigger**: Admin menekan tombol "Optimasi Jadwal" pada UI aplikasi web (CodeIgniter).
2. **Data Fetching**: *Controller* CodeIgniter mengirimkan data Dosen, Ruangan, dan Mata Kuliah ke *endpoint* REST API Flask.
3. **Evolusi**: Flask menjalankan inisialisasi populasi acak dan mengulang proses Seleksi -> Crossover -> Mutasi selama ratusan generasi (*Generations*).
4. **Result Save**: Jadwal terbaik (dengan penalti paling mendekati 0) dikembalikan ke *backend* CodeIgniter untuk disimpan secara permanen ke dalam tabel MySQL.

---

## BAB 4: PANDUAN INSTALASI DAN KONFIGURASI APLIKASI

Untuk menjalankan kode sumber (*source code*) pada mesin lokal, ikuti langkah-langkah berikut:

### 4.1 Persyaratan Sistem (*System Requirements*)
- Sistem Operasi: Windows, Linux, atau macOS.
- Web Server: XAMPP, MAMP, atau Laragon.
- Database: MySQL atau MariaDB.
- Bahasa Pemrograman: **PHP Versi 7.x** (Wajib, CodeIgniter 3 dapat mengalami error pada PHP versi 8+).

### 4.2 Langkah Instalasi
1. **Unduh Repositori**: *Clone* proyek dari Git dan ubah ke branch proyek yang dituju (misal: penjadwalan, hotel, dll).
   ```bash
   git clone https://github.com/your-repository/omnitags.git
   cd omnitags
   ```
2. **Pindahkan File**: Pindahkan folder tersebut ke direktori *web root*. Jika menggunakan XAMPP, pindahkan ke `C:\xampp\htdocs\omnitags`.
3. **Impor Database**: 
   - Buka `localhost/phpmyadmin` di browser.
   - Buat database baru (contoh: `db_omnitags`).
   - Impor file berekstensi `.sql` yang terdapat dalam *root* proyek.

### 4.3 Konfigurasi Framework
Buka file konfigurasi di dalam editor teks (misal: VSCode).
1. **Atur Base URL**: Buka file `application/config/config.php` dan sesuaikan dengan path lokal:
   ```php
   $config['base_url'] = 'http://localhost/omnitags/';
   ```
2. **Atur Koneksi Database**: Buka `application/config/database.php`:
   ```php
   $db['default'] = array(
       'hostname' => 'localhost',
       'username' => 'root',
       'password' => '',
       'database' => 'db_omnitags',
       'dbdriver' => 'mysqli'
   );
   ```

---

## BAB 5: PANDUAN PENGGUNAAN APLIKASI (USER MANUAL)

### 5.1 Import Data via Excel (Bulk Data Management)
Aplikasi ini mendukung *mass-input* data inti tanpa harus mengetik manual satu per satu melalui formulir web, difasilitasi oleh `ImportController.php`.

**Langkah Impor:**
1. Login ke dalam sistem sebagai Administrator.
2. Navigasi ke menu master data yang relevan (misal: Data Dosen, Data Ruangan, Data Mata Kuliah).
3. Klik tombol **Download Template**. File `.xlsx` dengan format header (kolom) yang sudah terstandarisasi akan terunduh.
4. Isi file Excel tersebut sesuai dengan header yang disediakan.
5. Klik tombol **Import Data**, pilih file Excel yang telah diisi, lalu pilih metode impor (tambahkan ke data yang ada, atau bersihkan tabel terlebih dahulu).
6. Sistem akan mengeksekusi iterasi pembacaan baris Excel (menggunakan library `Spreadsheet_lib`) dan memasukkannya ke database MySQL menggunakan alias tabel dinamis Omnitags.

### 5.2 Melakukan Optimasi Penjadwalan (Scheduling)
Jika proyek digunakan untuk manajemen akademik, admin harus mengeksekusi engine Algoritma Genetika untuk membuat jadwal otomatis.

**Langkah Penjadwalan:**
1. Pastikan seluruh **Data Master** (Semester, Dosen, Ruangan, Mata Kuliah, dan *Course Offerings*) telah terisi di dalam sistem.
2. Navigasi ke menu **Admin Penjadwalan**.
3. Pilih Semester Aktif dari *dropdown* menu.
4. Klik tombol **Mulai Optimasi (Run GA Optimizer)**.
5. Sistem akan menampilkan animasi *loading*. Selama proses ini:
   - Backend memanggil algoritma genetika (melalui `SchedulingController.php` atau API Flask eksternal).
   - Melakukan evaluasi ribuan kromosom selama durasi waktu yang ditetapkan (maksimal *timeout* 120 detik pada konfigurasi `set_time_limit(120)`).
6. Setelah proses evolusi selesai, layar akan menampilkan **Notifikasi Toast** berisikan pesan *"Optimasi GA selesai (generasi=X, skor=Y). Berhasil: A, Gagal: B."*
7. Seluruh kelas akan terisi secara otomatis pada hari, jam, dan ruangan yang optimal (tanpa bentrok). Admin tetap dapat menggeser manual jika diperlukan perubahan spesifik (*is_locked* = 1).

---
*(Dokumen ini dapat langsung disalin ke dalam Bab 3 atau Bab 4 di dalam draf penyusunan skripsi Anda)*
