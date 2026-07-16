# LAMPIRAN DOKUMENTASI SKRIPSI (ADDENDUM)
**Detail Teknis Sistem Informasi & Algoritma Genetika**

---

## 1. SKEMA BASIS DATA (Database Schema & ERD)
Sistem menggunakan pendekatan struktur *database* yang dikelola melalui alias Omnitags (Tabel E8 hingga E15). Berikut adalah pemetaan struktur tabel secara relasional:

### Tabel `tabel_e8` (Semesters)
- `id` (PK) : Identifier unik semester.
- `nama` : Nama semester (contoh: Ganjil 2026/2027).
- `status` : Status aktif semester.

### Tabel `tabel_e9` (Lecturers / Dosen)
- `id` (PK) : Identifier unik dosen.
- `nidn` : Nomor Induk Dosen Nasional.
- `nama` : Nama lengkap dosen beserta gelar.
- `email` : Email kontak dosen.
- `max_allocations` : Batas maksimal alokasi waktu mengajar dalam satu minggu.

### Tabel `tabel_e10` (Rooms / Ruangan)
- `id` (PK) : Identifier unik ruangan.
- `kode` : Kode ruangan (contoh: R-204, L-101).
- `nama` : Nama ruangan.
- `kapasitas` : Daya tampung maksimal mahasiswa.
- `tipe` : Jenis ruangan (`teori` atau `lab`).

### Tabel `tabel_e11` (Courses / Mata Kuliah)
- `id` (PK) : Identifier unik mata kuliah.
- `kode` : Kode mata kuliah (contoh: IF-101).
- `nama` : Nama mata kuliah.
- `id_prodi` (FK) : Relasi ke tabel Program Studi (`tabel_e15`).
- `id_jurusan` (FK) : Relasi ke tabel Jurusan (`tabel_e14`).
- `sks` : Bobot SKS yang menentukan durasi alokasi waktu.
- `requires_lab` : Boolean (1/0) apakah mata kuliah ini wajib di ruangan tipe `lab`.

### Tabel `tabel_e12` (Course Offerings / Kelas Dibuka)
- `id` (PK) : Identifier kelas yang dibuka.
- `id_semester` (FK) : Relasi ke Semester (`tabel_e8`).
- `id_course` (FK) : Relasi ke Mata Kuliah (`tabel_e11`).
- `id_lecturer` (FK) : Relasi ke Dosen yang ditugaskan (`tabel_e9`).
- `enrolled_students` : Jumlah mahasiswa terdaftar.

### Tabel `tabel_e13` (Scheduled Classes / Jadwal Terbentuk)
Tabel ini merupakan tabel utama hasil dari proses Algoritma Genetika.
- `id` (PK) : Identifier jadwal.
- `id_semester` (FK) : Relasi ke Semester.
- `id_course_offering` (FK) : Relasi ke Kelas Dibuka (`tabel_e12`).
- `id_room` (FK) : Relasi ke Ruangan (`tabel_e10`).
- `id_lecturer` (FK) : Relasi ke Dosen (`tabel_e9`).
- `day_of_week` : Hari pelaksanaan (1-5, Senin s/d Jumat).
- `start_allocation` : Alokasi waktu mulai (0-7).
- `is_locked` : Boolean (1/0) menentukan apakah jadwal dikunci manual oleh admin agar tidak terubah saat proses re-optimasi algoritma genetika.

---

## 2. TINJAUAN PUSTAKA (Literature Review)
*Bagian ini dapat disalin untuk Bab 2 (Tinjauan Pustaka) skripsi Anda.*

Dalam permasalahan penyusunan jadwal akademik (*Academic Timetabling Problem*), ruang pencarian (*search space*) solusi bersifat eksponensial seiring dengan bertambahnya entitas (dosen, ruangan, waktu, kelas). Kasus ini dikategorikan sebagai *NP-Hard Problem*. Beberapa metode komputasi kecerdasan buatan (*Artificial Intelligence*) sering digunakan untuk menyelesaikan permasalahan ini:

1. **Greedy Heuristic**: Pendekatan yang mengambil solusi lokal terbaik pada setiap langkah tanpa mempedulikan konsekuensi global. Pendekatan ini sangat cepat, namun seringkali terjebak pada *local optimum* dan gagal menghasilkan jadwal yang valid pada skenario yang padat.
2. **Constraint Satisfaction Problem (CSP)**: Pendekatan berbasis pemenuhan aturan mutlak (*hard constraints*). Sangat baik untuk institusi dengan aturan ketat, namun sering mengalami *deadlock* (kegagalan total) jika tidak ada solusi tunggal yang memenuhi 100% batasan.
3. **Simulated Annealing**: Algoritma optimasi yang terinspirasi dari proses pendinginan logam. Sangat baik untuk *fine tuning* (perbaikan jadwal minor), namun cenderung berjalan lambat dari titik awal pencarian (*initial state*).
4. **Algoritma Genetika (Genetic Algorithm - GA)**: Algoritma evolusioner komputasi metaheuristik yang terinspirasi dari teori seleksi alam evolusi Darwin. Menggunakan populasi jamak (*multiple candidate solutions*) secara paralel. Algoritma ini terbukti **sangat efektif** untuk optimasi penjadwalan berskala universitas karena kemampuannya terhindar dari jebakan *local optimum* melalui penggunaan operator **Mutasi**, mengeksplorasi kombinasi jadwal besar secara efisien melalui **Crossover**, dan dapat menoleransi pelanggaran ringan (mencari titik paling optimal mendekati global optimum) jika solusi 100% bebas-bentrok tidak memungkinkan secara matematis, yang dicapai dengan implementasi fungsi tujuan berbasis Penalti (*Penalty-based Fitness Function*).

Oleh karena itu, sistem ini menggunakan arsitektur algoritma genetika karena fleksibilitasnya dalam menangani himpunan kendala (*constraint sets*) gabungan antara alokasi jam mengajar dosen, kapasitas batas ruangan, serta kesesuaian tipe ruangan laboratorium dan teori.

---

## 3. DIAGRAM UML (Unified Modeling Language)

### 3.1 Use Case Diagram (Admin & Sistem)
Diagram ini menjelaskan interaksi aktor Administrator terhadap sistem.
```mermaid
flowchart LR
    Admin([Administrator])
    
    subgraph Sistem Omnitags & Penjadwalan
        UC1(Manajemen Master Data)
        UC2(Import Data via Excel)
        UC3(Membuka Kelas Semester)
        UC4(Jalankan Optimasi Algoritma Genetika)
        UC5(Kunci / Edit Manual Jadwal)
        UC6(Akses Flask Engine)
    end
    
    Admin --> UC1
    Admin --> UC2
    Admin --> UC3
    Admin --> UC4
    Admin --> UC5
    
    UC4 -.->|include| UC6
```

### 3.2 Sequence Diagram (Alur Proses Algoritma Genetika)
Diagram urutan komunikasi antara komponen Frontend, CodeIgniter, Flask, dan Database.
```mermaid
sequenceDiagram
    actor Admin
    participant CI3 as Omnitags (CodeIgniter 3)
    participant FA as Engine GA (Flask)
    participant DB as MySQL Database

    Admin->>CI3: Klik "Mulai Optimasi" (Semester ID)
    activate CI3
    
    CI3->>DB: Fetch Data (Ruang, Dosen, Kelas)
    activate DB
    DB-->>CI3: Return Data Master
    deactivate DB
    
    CI3->>FA: POST /run-ga (Kirim Data via JSON Payload)
    activate FA
    Note right of FA: 1. Generate Populasi Awal
    Note right of FA: 2. Evaluasi Fitness (Sistem Penalti)
    Note right of FA: 3. Iterasi: Selection, Crossover, Mutation
    FA-->>CI3: Return Response (Jadwal Terbaik)
    deactivate FA
    
    CI3->>DB: DELETE Jadwal Lama (di mana is_locked = 0)
    activate DB
    CI3->>DB: INSERT Bulk Hasil Jadwal Baru
    DB-->>CI3: Konfirmasi Sukses
    deactivate DB
    
    CI3-->>Admin: Redirect halaman & Notifikasi Toast Berhasil
    deactivate CI3
```

---

## 4. SPESIFIKASI API (Integrasi Flask Backend)

Backend *CodeIgniter 3* dapat berkomunikasi dengan modul komputasi cerdas *Flask* menggunakan protokol HTTP *RESTful API*. Berikut adalah spesifikasi dokumen antarmukanya.

### **Endpoint: POST `/run-ga`**
- **Tujuan**: Menjalankan proses pencarian jadwal optimal menggunakan algoritma genetika berdasarkan *state* data universitas yang diberikan.
- **Request Headers**: `Content-Type: application/json`
- **Request Format** (JSON Payload):
  ```json
  {
    "semester_id": 1,
    "generations": 150,
    "population_size": 30,
    "mutation_rate": 0.12,
    "offerings": [
       {
         "id": 101, 
         "lecturer_id": 10, 
         "sks": 3, 
         "requires_lab": 1, 
         "enrolled_students": 35
       }
    ],
    "rooms": [
       {
         "id": 5, 
         "capacity": 40, 
         "type": "lab"
       }
    ]
  }
  ```
- **Response Format** (JSON):
  Sistem akan mengembalikan array JSON bersarang yang berisi kombinasi kromosom (*chromosome*) yang memiliki nilai *fitness* terbaik (mendekati 0).
  ```json
  {
    "best_solution": {
      "fitness": 0,
      "conflicts": 0,
      "chromosome": [
        {
          "offering_id": 101,
          "room_id": 5,
          "day": 2,
          "allocation": 1
        }
      ]
    },
    "execution_time_ms": 1450,
    "generations_run": 150
  }
  ```
