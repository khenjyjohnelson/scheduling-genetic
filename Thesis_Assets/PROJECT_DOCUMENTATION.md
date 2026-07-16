# 🏷️ Omnitags - Custom ORM Framework untuk CodeIgniter 3

## Deskripsi Proyek

**Omnitags** adalah custom-built **Object-Relational Mapping (ORM)** framework yang dirancang untuk meningkatkan fleksibilitas dan skalabilitas dalam pengembangan aplikasi web menggunakan CodeIgniter 3. Dengan menggabungkan manajemen database terstruktur dengan konfigurasi dinamis, Omnitags menyederhanakan interaksi antara data, routing, dan struktur file dalam sebuah proyek. Fitur utamanya adalah integrasi file **JSON environment Postman** untuk mengelola skema, field, dan routing secara dinamis.

Proyek ini bertujuan untuk mengefisienkan penggunaan framework, memudahkan deployment, dan pengelolaan berbagai proyek web tanpa perlu proses copy-paste yang berulang-ulang melalui sistem manajemen berbasis branch.

### Fitur Utama

#### ⚙️ **Core Framework:**
- **Dynamic ORM**: Manajemen database yang dinamis dan terstruktur.
- **Postman JSON Integration**: Menggunakan file JSON dari environment Postman untuk manajemen skema database, input form, routing, dan struktur file.
- **Branch-based Deployment**: Menghilangkan duplikasi kode manual dengan memanfaatkan Git branch untuk setiap proyek berbeda.

#### 🚀 **Manajemen Proyek Dinamis:**
- **Rapid Prototyping**: Memungkinkan pembuatan sistem fungsional (seperti inventory system) dalam waktu kurang dari 1 jam.
- **Scalability**: Skalabel untuk berbagai jenis proyek web mulai dari sistem inquiry, edukasi, manajemen hotel, hingga platform komunitas.

---

## 📸 Contoh Proyek yang Dibangun

Meskipun Omnitags merupakan framework di belakang layar, berikut adalah berbagai UI/Sistem yang berhasil di-deploy menggunakan sistem branch Omnitags:

### 1. **Hotel Hebat (Sistem Manajemen Hotel)**
Sistem manajemen hotel komprehensif untuk pemesanan kamar, transaksi, dan operasi hotel.

```text
┌─────────────────────────────────────┐
│          HOTEL HEBAT                │
│                                     │
│  [ Cari Kamar ] [ Manajemen Tamu ]  │
│                                     │
│  Kamar Tersedia: 24                 │
│  Transaksi Hari Ini: Rp 5.000.000   │
│                                     │
│       [ Booking Sekarang ]          │
└─────────────────────────────────────┘
```

### 2. **BarangMaster (Sistem Inventory)**
Sistem pelacakan inventori dan manajemen stok yang dikembangkan secara kilat.

### 3. **RecycleAware**
Platform kesadaran daur ulang plastik berbasis komunitas.

### 4. **Sistem Penjadwalan Universitas (Genetic Algorithm)**
Sistem penjadwalan otomatis untuk optimasi jadwal kuliah, alokasi ruang ujian, dan penugasan dosen.

**Mekanisme Genetic Algorithm (GA):**
- **Representasi Kromosom**: Setiap "gen" merepresentasikan satu kelas yang dijadwalkan (Mata Kuliah, Dosen, Ruangan, Jam).
- **Fungsi Fitness (Penalty System)**: Evaluasi jadwal berdasarkan batasan. Semakin banyak bentrok (dosen/ruang), semakin besar penaltinya (misal: dosen bentrok -100).
- **Evolusi Jadwal**: Melakukan *Selection*, *Crossover* (menukar jadwal antar parent), dan *Mutation* (memindahkan kelas secara acak) untuk menemukan jadwal paling optimal.
- **Arsitektur API**: Backend komputasi di-handle oleh **Flask (Python)** secara asynchronous karena proses optimasi yang berat, kemudian hasilnya dikembalikan via REST API.

---

## 🛠️ Tech Stack

### **Backend Framework**
| Technology | Version | Purpose |
|---|---|---|
| **PHP** | 7.x | Bahasa pemrograman utama (karena kompatibilitas CI3) |
| **CodeIgniter** | 3.x | Base PHP framework |
| **Omnitags ORM**| Custom | Object-Relational Mapping dinamis |

### **Database**
| Technology | Purpose |
|---|---|
| **MySQL / MariaDB** | Relational database management |
| **JSON** | Skema dinamis dan konfigurasi |

### **Development Tools**
| Tool | Purpose |
|---|---|
| **Git** | Sistem kontrol versi dan manajemen branch proyek |
| **Postman** | Pengelolaan environment JSON |
| **XAMPP / Laragon** | Local web server environment |

### **Architecture Pattern**
- **MVC Pattern**: Model-View-Controller (Bawaan CodeIgniter 3)
- **Dynamic Routing**: Konfigurasi route via JSON
- **Branch-based Strategy**: Manajemen environment proyek menggunakan repository Git branch

---

## 🚀 Cara Menjalankan Kode

### **Prerequisites**
Sebelum menjalankan proyek, pastikan sudah terinstall:
- **PHP 7.x** (PHP 8+ mungkin tidak kompatibel dengan CodeIgniter 3).
- **Web Server** seperti Laragon atau XAMPP.
- **MySQL Database**.
- **Git** (Untuk manajemen branch).

### **Setup Langkah-demi-Langkah**

#### **1. Clone Repository**
Buka terminal dan clone repositori proyek:
```bash
git clone https://github.com/your-repository/omnitags.git
cd omnitags
```

#### **2. Pindahkan ke Root Web Server**
- **XAMPP**: Pindahkan folder proyek ke `C:\xampp\htdocs\omnitags`
- **Laragon**: Pindahkan folder proyek ke `C:\laragon\www\omnitags`

#### **3. Konfigurasi Base URL**
Buka file `application/config/config.php` dan sesuaikan base URL:
```php
$config['base_url'] = 'http://localhost/omnitags/'; // Sesuaikan dengan environment lokal Anda
```

#### **4. Konfigurasi Database**
Buka file `application/config/database.php` dan atur kredensial database:
```php
$db['default'] = array(
    'hostname' => 'localhost',
    'username' => 'root',
    'password' => '',
    'database' => 'nama_database_proyek',
    'dbdriver' => 'mysqli'
);
```

#### **5. Import Database Schema**
1. Buka phpMyAdmin (biasanya di `http://localhost/phpmyadmin`).
2. Buat database baru.
3. Import file `.sql` yang disediakan untuk proyek branch tersebut.

#### **6. Atur Permissions (Khusus Linux/Mac)**
Pastikan folder cache dan log dapat ditulis:
```bash
chmod -R 775 application/cache
chmod -R 775 application/logs
```

#### **7. Akses Aplikasi**
Jalankan web server (Apache/MySQL) lalu buka browser ke:
**http://localhost/omnitags/**

---

## 📝 File Utama yang Dimodifikasi

### **Core Framework Configuration**
- `application/config/config.php` - Base URL & setting utama CodeIgniter
- `application/config/database.php` - Kredensial koneksi MySQL
- `.htaccess` - Aturan URL routing (RewriteEngine untuk menghilangkan index.php)

### **Dynamic Assets**
- **JSON Environment Files**: File JSON (seringkali terhubung dari Postman) yang menentukan skema dinamis dan fields.

---

## 📞 Support & Documentation

- **CodeIgniter 3 Docs**: https://codeigniter.com/userguide3/
- **Postman Learning Center**: https://learning.postman.com/

---

**Project Status**: ✅ Fully Functional Framework
