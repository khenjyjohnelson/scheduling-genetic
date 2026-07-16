# Omnitags - Tugas Dokumentasi Proyek

## 1. 📸 Konsep & Arsitektur Proyek

### **Konsep Framework Dinamis (ASCII)**
```
╔════════════════════════════════════════════════════════════════╗
║                   OMNITAGS ORM ARCHITECTURE                    ║
╠════════════════════════════════════════════════════════════════╣
║                                                                ║
║  [ Postman Environment ]  ─────────┐                           ║
║       (JSON Schema)                │                           ║
║                                    ▼                           ║
║  ┌──────────────────────────────────────────────────────────┐  ║
║  │                     OMNITAGS CORE                        │  ║
║  │  ┌────────────┐   ┌─────────────┐   ┌─────────────────┐  │  ║
║  │  │ JSON Parser│ ─▶│ ORM Mapping │ ─▶│ Dynamic Routing │  │  ║
║  │  └────────────┘   └─────────────┘   └─────────────────┘  │  ║
║  └──────────────────────────────────────────────────────────┘  ║
║                                    │                           ║
║                                    ▼                           ║
║  ┌──────────────────────────────────────────────────────────┐  ║
║  │                CODEIGNITER 3 FOUNDATION                  │  ║
║  │  [ Models ]        [ Views ]        [ Controllers ]      │  ║
║  └──────────────────────────────────────────────────────────┘  ║
║                                    │                           ║
║                                    ▼                           ║
║  [ MySQL Database ] ◀──────────────┘                           ║
║                                                                ║
╚════════════════════════════════════════════════════════════════╝
```
- Menghubungkan JSON schema langsung dengan ORM Mapping.
- Mengurangi pengulangan kode melalui struktur dinamis.
- Mengandalkan konfigurasi environment dari file eksternal (Postman).

---

### **Branch-Based Deployment Strategy**
```
╔════════════════════════════════════════════════════════════════╗
║  Manajemen Proyek via Git Branch                               ║
╠════════════════════════════════════════════════════════════════╣
║                                                                ║
║  main (Omnitags Core)                                          ║
║   │                                                            ║
║   ├─▶ branch: hotel-hebat (Booking System)                     ║
║   │                                                            ║
║   ├─▶ branch: recycle-aware (Community Platform)               ║
║   │                                                            ║
║   ├─▶ branch: barang-master (Inventory System)                 ║
║   │                                                            ║
║   └─▶ branch: uvers-tpl (Educational Platform)                 ║
║                                                                ║
╚════════════════════════════════════════════════════════════════╝
```

---

### **Arsitektur Optimasi Penjadwalan (Genetic Algorithm)**
Untuk menangani fitur penjadwalan cerdas (kuliah/ujian), sistem berintegrasi dengan engine Python Flask.

```text
╔════════════════════════════════════════════════════════════════╗
║                   SCHEDULING GA ENGINE                         ║
╠════════════════════════════════════════════════════════════════╣
║                                                                ║
║  [ Frontend (FlutterFlow / Web) ]                              ║
║              │ (REST API via POST)                             ║
║              ▼                                                 ║
║  ┌──────────────────────────────────────────────────────────┐  ║
║  │                  FASTAPI BACKEND                         │  ║
║  │                                                          │  ║
║  │  [ Genetic Algorithm Engine ]                            │  ║
║  │   ├─ 1. Generate Random Schedules (Populasi Awal)        │  ║
║  │   ├─ 2. Evaluate Fitness (Sistem Penalti Bentrok)        │  ║
║  │   ├─ 3. Selection (Pilih Jadwal Terbaik)                 │  ║
║  │   ├─ 4. Crossover (Tukar Kombinasi Jadwal)               │  ║
║  │   └─ 5. Mutation (Pindahkan Kelas Secara Acak)           │  ║
║  └──────────────────────────────────────────────────────────┘  ║
║              │                                                 ║
║              ▼                                                 ║
║  [ MySQL / PostgreSQL Database ]                               ║
║   (Tables: lecturers, rooms, courses, timeslots)               ║
║                                                                ║
╚════════════════════════════════════════════════════════════════╝
```
- **Kenapa Flask?** Karena komputasi Genetic Algorithm sangat berat di sisi backend, Flask menyediakan performa yang cepat secara *asynchronous* dan terintegrasi baik dengan ekosistem Python untuk algoritma genetika.
- **Fungsi Fitness**: Mengevaluasi jadwal dengan mengurangi nilai (penalti) apabila terjadi tabrakan ruang, waktu, kapasitas, atau tipe ruangan (misal: lab).

---

## 2. 🛠️ Tech Stack yang Digunakan

### **Backend Framework & Database**
```text
┌─────────────────────────────────────┐
│ PHP 7.x                             │
│ └─ CodeIgniter 3.x (Web Framework)  │
│    └─ Omnitags Custom ORM           │
│                                     │
│ Database:                           │
│ └─ MySQL / MariaDB                  │
│    (Driver: mysqli)                 │
│                                     │
│ Config & Schema:                    │
│ └─ JSON (via Postman Environments)  │
└─────────────────────────────────────┘
```

### **Development & Deployment**
| Tool | Purpose |
|------|---------|
| Git | Manajemen kode base dan branch strategy |
| XAMPP / Laragon | Local server untuk Apache dan MySQL |
| Postman | Manajemen dan pengujian API serta skema environment JSON |

---

## 3. 🚀 Cara Menjalankan Kodenya

### **Prerequisites**
- ✅ **PHP 7.x** (Penting: CodeIgniter 3 bisa bermasalah di PHP 8+)
- ✅ **MySQL**
- ✅ **XAMPP / Laragon**
- ✅ **Git**

---

### **Langkah Instalasi**

**1. Clone Proyek**
```bash
git clone https://github.com/your-repository/omnitags.git
cd omnitags
```
*(Checkout ke branch proyek yang diinginkan, misal: `git checkout barang-master`)*

**2. Setup di Local Server**
Pindahkan folder hasil clone ke dalam web server lokal Anda:
- XAMPP: `C:\xampp\htdocs\omnitags`
- Laragon: `C:\laragon\www\omnitags`

**3. Konfigurasi Database**
Buka `application/config/database.php` dan sesuaikan:
```php
$db['default'] = array(
    'hostname' => 'localhost',
    'username' => 'root',
    'password' => '',
    'database' => 'db_omnitags_proyek',
    'dbdriver' => 'mysqli'
);
```

**4. Konfigurasi Base URL**
Buka `application/config/config.php` dan isi URL lokal Anda:
```php
$config['base_url'] = 'http://localhost/omnitags/';
```

**5. Import Database**
- Buka `http://localhost/phpmyadmin`
- Buat database `db_omnitags_proyek`
- Import file `.sql` proyek.

**6. Jalankan Aplikasi**
Buka URL pada browser:
**http://localhost/omnitags/**

---

### **Troubleshooting**

#### ❌ **Error: Blank Screen / Layar Putih**
```
Penyebab: Kemungkinan menggunakan PHP 8+ atau error tersembunyi.
Solusi: 
1. Pastikan versi PHP adalah 7.x.
2. Buka file index.php di root proyek dan tambahkan:
   error_reporting(E_ALL);
   ini_set('display_errors', 1);
```

#### ❌ **Error: 404 Page Not Found saat navigasi**
```
Penyebab: URL Rewrite tidak aktif atau file .htaccess hilang.
Solusi: Buat file .htaccess di root folder dengan isi:

RewriteEngine On
RewriteCond %{REQUEST_FILENAME} !-f
RewriteCond %{REQUEST_FILENAME} !-d
RewriteRule ^(.*)$ index.php/$1 [L]
```

#### ❌ **Error: Database Connection Failed**
```
Pastikan MySQL service di XAMPP/Laragon sudah jalan dan username/password di database.php benar.
```

---

## 📝 Folder Structure Umum (CodeIgniter 3 + Omnitags)
```text
omnitags/
├── application/
│   ├── config/
│   │   ├── config.php (Base URL)
│   │   ├── database.php (Koneksi Database)
│   │   └── routes.php (Routing Dinamis)
│   ├── controllers/ (Logic & API Handling)
│   ├── models/ (Omnitags ORM Logic)
│   └── views/ (Frontend UI)
├── system/ (Core CodeIgniter 3)
├── index.php (Front Controller)
├── .htaccess (URL Rewriting)
└── README.md (Dokumentasi Utama)
```

---

## ✅ Checklist Sebelum Implementasi / Deployment Baru

- [ ] Versi PHP server adalah 7.x
- [ ] Base URL di `config.php` sudah disesuaikan dengan domain atau localhost
- [ ] Kredensial di `database.php` sesuai dengan server/database
- [ ] File `.sql` sudah di-import ke database tujuan
- [ ] File `.htaccess` sudah terkonfigurasi dengan benar untuk menghilangkan `index.php`
- [ ] Branch git yang aktif sesuai dengan proyek yang diinginkan
- [ ] File JSON environment ter-load dengan sempurna (jika ada setup manual)

---

**Status**: ✅ Documentation Complete  
