
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&family=JetBrains+Mono:wght@400;500;600&display=swap" rel="stylesheet">
<link rel="stylesheet" href="http://localhost:5001/static/style.css">
<link rel="stylesheet" href="http://localhost:5001/static/scheduling.css">

<div class="row mb-2 align-items-center">
  <div class="col-md-9 d-flex align-items-center">
    <h1><?= $title ?> (Scheduling Dashboard)</h1>
  </div>
</div>
<hr>

<div class="card border-0 shadow-sm" style="min-height: 800px; padding: 20px;">
  <div class="card-body p-0">
    <div class="scheduling-app-container" data-theme="light">
        <main class="main-content">
            
        <!-- Data Source & Selector -->
        <section class="semester-bar glass-card" id="semesterBar">
            <div class="semester-selector" style="display:flex; align-items:center; gap:16px; flex-wrap:wrap;">
                <div style="display:flex; align-items:center; gap:8px;">
                    <label for="dataSourceSelect" style="white-space:nowrap;">
                        <svg width="18" height="18" viewBox="0 0 18 18" fill="none">
                            <path d="M9 2L2 6l7 4 7-4-7-4z" stroke="currentColor" stroke-width="1.5" stroke-linejoin="round"/>
                            <path d="M2 12l7 4 7-4" stroke="currentColor" stroke-width="1.5" stroke-linejoin="round"/>
                            <path d="M2 9l7 4 7-4" stroke="currentColor" stroke-width="1.5" stroke-linejoin="round"/>
                        </svg>
                        Sumber Data
                    </label>
                    <select id="dataSourceSelect" style="min-width:160px;">
                        <option value="p3">Form P3</option>
                        <option value="semester">Tahun Ajaran</option>
                    </select>
                </div>

                <!-- Semester selector (hidden by default) -->
                <div id="semesterSelectorWrap" style="display:none; align-items:center; gap:8px;">
                    <label for="semesterSelect" style="white-space:nowrap;">
                        <svg width="18" height="18" viewBox="0 0 18 18" fill="none">
                            <rect x="2" y="3" width="14" height="12" rx="2" stroke="currentColor" stroke-width="1.5"/>
                            <path d="M2 7h14" stroke="currentColor" stroke-width="1.5"/>
                            <path d="M6 1v4M12 1v4" stroke="currentColor" stroke-width="1.5" stroke-linecap="round"/>
                        </svg>
                        Tahun Ajaran
                    </label>
                    <select id="semesterSelect">
                        <option value="">— Pilih Tahun Ajaran —</option>
                    </select>
                </div>

                <!-- Batch selector (shown by default) -->
                <div id="batchSelectorWrap" style="display:flex; align-items:center; gap:8px;">
                    <label for="batchSelect" style="white-space:nowrap;">
                        <svg width="18" height="18" viewBox="0 0 18 18" fill="none">
                            <rect x="3" y="2" width="12" height="14" rx="2" stroke="currentColor" stroke-width="1.5"/>
                            <path d="M6 6h6M6 9h6M6 12h4" stroke="currentColor" stroke-width="1.2" stroke-linecap="round"/>
                        </svg>
                        Batch P3
                    </label>
                    <select id="batchSelect">
                        <option value="">— Pilih Batch —</option>
                    </select>
                    <!-- Import Button -->
                    <input type="file" id="p3FileInput" accept=".xlsx, .xls" style="display:none;" />
                    <button id="importP3Btn" class="btn" style="padding: 6px 12px; font-size: 13px; background: rgba(129, 140, 248, 0.15); border: 1px solid rgba(129, 140, 248, 0.3); color: #c7d2fe; border-radius: 6px; cursor: pointer; white-space: nowrap; margin-left: 4px;">
                        <svg width="14" height="14" viewBox="0 0 14 14" fill="none" style="margin-right: 4px; vertical-align: text-bottom;">
                            <path d="M7 1v8M4 6l3-3 3 3M2 11h10" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"/>
                        </svg>
                        Import
                    </button>
                </div>
            </div>
            <div class="semester-info" id="semesterInfo">
                <span class="info-chip" id="offeringsCount">
                    <svg width="14" height="14" viewBox="0 0 14 14" fill="none"><path d="M2 4h10M2 7h10M2 10h6" stroke="currentColor" stroke-width="1.2" stroke-linecap="round"/></svg>
                    <span>0 Penawaran</span>
                </span>
                <span class="info-chip" id="scheduledCount">
                    <svg width="14" height="14" viewBox="0 0 14 14" fill="none"><path d="M5 7l2 2 4-4" stroke="currentColor" stroke-width="1.2" stroke-linecap="round" stroke-linejoin="round"/><circle cx="7" cy="7" r="5.5" stroke="currentColor" stroke-width="1.2"/></svg>
                    <span>0 Dijadwalkan</span>
                </span>
            </div>
        </section>

        <!-- GA Config + Actions -->
        <section class="action-bar glass-card" id="actionBar" style="display:none;">
            <div class="config-inline">
                <div class="config-inline-group" title="Jumlah variasi jadwal yang akan dibuat untuk dicari yang terbaik">
                    <label>Jumlah Opsi Jadwalku</label>
                    <input type="number" id="cfgPopulation" value="100" min="20" max="500">
                </div>
                <div class="config-inline-group" title="Berapa kali sistem akan mengulang proses perbaikan jadwal">
                    <label>Batas Putaran</label>
                    <input type="number" id="cfgGenerations" value="150" min="10" max="500">
                </div>
                <div class="config-inline-group" title="Peluang sistem mencoba mengacak jadwal untuk menghindari jalan buntu">
                    <label>Tingkat Pengacakan</label>
                    <input type="number" id="cfgMutation" value="0.2" min="0" max="1" step="0.05">
                </div>
                <div class="config-inline-group" title="Jumlah jadwal terbaik yang selalu dipertahankan ke putaran selanjutnya">
                    <label>Simpan Terbaik</label>
                    <input type="number" id="cfgElitism" value="10" min="1" max="50">
                </div>
            </div>
            <div class="action-buttons">
                <button class="btn-preview" id="btnPreview" onclick="runPreview()">
                    <svg width="18" height="18" viewBox="0 0 18 18" fill="none">
                        <circle cx="9" cy="9" r="6.5" stroke="currentColor" stroke-width="1.5"/>
                        <circle cx="9" cy="9" r="2.5" fill="currentColor"/>
                    </svg>
                    Buat Jadwal Sementara
                </button>
                <button class="btn-optimize" id="btnOptimize" onclick="runOptimize()">
                    <svg width="18" height="18" viewBox="0 0 18 18" fill="none">
                        <path d="M5 3l10 6-10 6V3z" fill="currentColor"/>
                    </svg>
                    Terapkan & Simpan Jadwal
                </button>
            </div>
        </section>

        <!-- Results -->
        <section class="results-section" id="resultsSection" style="display:none;">
            <!-- Stats Row -->
            <div class="stats-row">
                <div class="stat-card glass-card">
                    <div class="stat-icon best">
                        <svg width="24" height="24" viewBox="0 0 24 24" fill="none"><path d="M12 2l3.09 6.26L22 9.27l-5 4.87L18.18 21 12 17.27 5.82 21 7 14.14 2 9.27l6.91-1.01L12 2z" fill="currentColor"/></svg>
                    </div>
                    <div class="stat-data" title="Semakin tinggi skor, semakin sedikit bentrokan yang terjadi">
                        <span class="stat-label">Kualitas (Skor)</span>
                        <span class="stat-value" id="sFitness">-</span>
                    </div>
                </div>
                <div class="stat-card glass-card">
                    <div class="stat-icon x-val">
                        <svg width="24" height="24" viewBox="0 0 24 24" fill="none"><path d="M5 7l2 2 4-4" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/><path d="M5 17l2 2 4-4" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/><path d="M13 6h8M13 12h8M13 18h8" stroke="currentColor" stroke-width="2" stroke-linecap="round"/></svg>
                    </div>
                    <div class="stat-data">
                        <span class="stat-label">Kelas Terjadwal</span>
                        <span class="stat-value" id="sAssigned">-</span>
                    </div>
                </div>
                <div class="stat-card glass-card">
                    <div class="stat-icon chromo">
                        <svg width="24" height="24" viewBox="0 0 24 24" fill="none"><path d="M12 9v4M12 17h.01M5.07 19A11 11 0 0121 12 11 11 0 005.07 19z" stroke="currentColor" stroke-width="2" stroke-linecap="round"/></svg>
                    </div>
                    <div class="stat-data">
                        <span class="stat-label">Jadwal Bentrok</span>
                        <span class="stat-value" id="sConflicts">-</span>
                    </div>
                </div>
                <div class="stat-card glass-card">
                    <div class="stat-icon gen">
                        <svg width="24" height="24" viewBox="0 0 24 24" fill="none"><path d="M12 2v4m0 12v4M4.93 4.93l2.83 2.83m8.48 8.48l2.83 2.83M2 12h4m12 0h4" stroke="currentColor" stroke-width="2" stroke-linecap="round"/></svg>
                    </div>
                    <div class="stat-data">
                        <span class="stat-label">Putaran Selesai</span>
                        <span class="stat-value" id="sGenerations">-</span>
                    </div>
                </div>
            </div>

            <!-- Fitness Chart -->
            <div class="chart-card glass-card">
                <h3>Grafik Peningkatan Kualitas</h3>
                <div class="chart-container">
                    <canvas id="schedFitnessChart"></canvas>
                </div>
            </div>

            <!-- Timetable Grid -->
            <div class="timetable-card glass-card">
                <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 16px;">
                    <h3 style="margin: 0;">Jadwal Perkuliahan</h3>
                </div>

                <!-- Arsip Kelas -->
                <div class="archive-box" id="archiveBox" ondragover="handleDragOverArchive(event)" ondrop="handleDropArchive(event)">
                    <div style="font-weight: 600; margin-bottom: 8px;">Arsip / Belum Terjadwal</div>
                    <div style="font-size: 0.85rem; color: #64748b; margin-bottom: 12px;">Tarik kelas ke sini untuk menghapusnya dari jadwal (agar tidak bentrok).</div>
                    <div class="archive-list" id="archiveList"></div>
                </div>

                <div class="timetable-wrapper" id="timetableWrapper">
                    <!-- Generated by JS -->
                </div>
            </div>

            <!-- Recommendations Panel -->
            <div class="recommendations-card glass-card" id="recommendationsCard" style="display:none; margin-bottom: 24px; border-left: 4px solid #ef4444; background: rgba(254, 242, 242, 0.9);">
                <h3 style="color: #ef4444; display: flex; align-items: center; gap: 8px; margin: 0;">
                    <svg width="20" height="20" viewBox="0 0 20 20" fill="none"><path d="M10 3L3 17h14L10 3z" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"/><path d="M10 8v4M10 15h.01" stroke="currentColor" stroke-width="2" stroke-linecap="round"/></svg>
                    Saran Tindakan Pencegahan Bentrok
                </h3>
                <ul id="recommendationsList" style="margin-top: 12px; margin-bottom: 0; padding-left: 24px; color: #b91c1c; font-weight: 500;">
                    <!-- Generated by JS -->
                </ul>
            </div>

            <!-- Schedule Table -->
            <div class="table-card glass-card">
                <h3>Kelas Terjadwal</h3>
                <div class="table-controls" style="display: flex; align-items: center; gap: 12px; margin-bottom: 12px; flex-wrap: wrap;">
                    <div class="filter-group" style="display: flex; align-items: center; gap: 8px;">
                        <label for="filterConflict" style="font-size: 0.85rem; font-weight: 500;">Filter:</label>
                        <select id="filterConflict" onchange="applyTableFilters()" style="padding: 6px 10px; border-radius: 8px; border: 1px solid var(--border-glass); background: var(--bg-card); color: inherit; font-size: 0.82rem;">
                            <option value="all">Semua</option>
                            <option value="conflict">Bentrok Saja</option>
                            <option value="ok">Tanpa Bentrok</option>
                        </select>
                    </div>
                    <div class="search-group" style="display: flex; align-items: center; gap: 8px;">
                        <label for="searchSchedule" style="font-size: 0.85rem; font-weight: 500;">Cari:</label>
                        <input type="text" id="searchSchedule" placeholder="Kode/Nama/Dosen..." oninput="applyTableFilters()" style="padding: 6px 10px; border-radius: 8px; border: 1px solid var(--border-glass); background: var(--bg-card); color: inherit; font-size: 0.82rem; width: 180px;">
                    </div>
                </div>
                <div class="table-wrapper">
                    <table id="scheduleTable">
                        <thead>
                            <tr>
                                <th class="sortable" data-sort-key="course_name" onclick="sortScheduleTable('course_name')">Mata Kuliah <span class="sort-arrow">▲</span></th>
                                <th class="sortable" data-sort-key="sks" onclick="sortScheduleTable('sks')">SKS <span class="sort-arrow"></span></th>
                                <th class="sortable" data-sort-key="section" onclick="sortScheduleTable('section')">Kelas Semester <span class="sort-arrow"></span></th>
                                <th class="sortable" data-sort-key="lecturer_name" onclick="sortScheduleTable('lecturer_name')">Dosen <span class="sort-arrow"></span></th>
                                <th class="sortable" data-sort-key="room_code" onclick="sortScheduleTable('room_code')">Ruangan <span class="sort-arrow"></span></th>
                                <th class="sortable" data-sort-key="day" onclick="sortScheduleTable('day')">Hari <span class="sort-arrow"></span></th>
                                <th class="sortable" data-sort-key="start_allocation" onclick="sortScheduleTable('start_allocation')">Sesi <span class="sort-arrow"></span></th>
                                <th class="sortable" data-sort-key="enrolled_students" onclick="sortScheduleTable('enrolled_students')">Mahasiswa <span class="sort-arrow"></span></th>
                                <th>Keterangan</th>
                            </tr>
                        </thead>
                        <tbody id="scheduleBody">
                        </tbody>
                    </table>
                </div>
            </div>

            <!-- Export Bar -->
            <div class="export-bar glass-card" id="exportBar" style="display:none;">
                <div class="export-info">
                    <svg width="20" height="20" viewBox="0 0 20 20" fill="none"><path d="M3 17h14M10 3v10M10 13l-4-4M10 13l4-4" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"/></svg>
                    <span>Ekspor jadwal ke format Excel yang sesuai dengan templat universitas</span>
                </div>
                <button class="btn-export" id="btnExport" onclick="exportExcel()">
                    <svg width="18" height="18" viewBox="0 0 18 18" fill="none"><path d="M9 2v10M9 12l-3-3M9 12l3-3M4 16h10" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"/></svg>
                    Ekspor Excel
                </button>
            </div>
        </section>

        <!-- Offerings Table (shown when semester selected) -->
        <section class="table-card glass-card" id="offeringsSection" style="display:none;">
            <h3>Penawaran Mata Kuliah</h3>
            <div class="table-wrapper">
                <table id="offeringsTable">
                    <thead>
                        <tr>
                            <th>#</th>
                            <th>Kode MK</th>
                            <th>Nama Mata Kuliah</th>
                            <th>SKS</th>
                            <th>Lab?</th>
                            <th>Dosen</th>
                            <th>Kelas Semester</th>
                            <th>Terdaftar</th>
                        </tr>
                    </thead>
                    <tbody id="offeringsBody">
                    </tbody>
                </table>
            </div>
        </section>

        <!-- Empty State -->
        <section class="empty-state" id="emptyState">
            <div class="empty-illustration">
                <svg width="100" height="100" viewBox="0 0 100 100" fill="none">
                    <rect x="10" y="15" width="25" height="18" rx="3" stroke="url(#sg1)" stroke-width="2" opacity="0.6"/>
                    <rect x="40" y="15" width="25" height="18" rx="3" stroke="url(#sg1)" stroke-width="2"/>
                    <rect x="70" y="15" width="20" height="18" rx="3" stroke="url(#sg2)" stroke-width="2" opacity="0.6"/>
                    <rect x="10" y="40" width="25" height="18" rx="3" stroke="url(#sg2)" stroke-width="2"/>
                    <rect x="40" y="40" width="25" height="18" rx="3" stroke="url(#sg1)" stroke-width="2" opacity="0.6"/>
                    <rect x="70" y="40" width="20" height="18" rx="3" stroke="url(#sg1)" stroke-width="2"/>
                    <rect x="10" y="65" width="25" height="18" rx="3" stroke="url(#sg1)" stroke-width="2"/>
                    <rect x="40" y="65" width="25" height="18" rx="3" stroke="url(#sg2)" stroke-width="2" opacity="0.6"/>
                    <circle cx="82" cy="74" r="8" stroke="url(#sg2)" stroke-width="2"/>
                    <path d="M79 74l2 2 4-4" stroke="url(#sg2)" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"/>
                    <defs>
                        <linearGradient id="sg1" x1="0" y1="0" x2="100" y2="100"><stop stop-color="#818cf8"/><stop offset="1" stop-color="#c084fc"/></linearGradient>
                        <linearGradient id="sg2" x1="0" y1="0" x2="100" y2="100"><stop stop-color="#c084fc"/><stop offset="1" stop-color="#f472b6"/></linearGradient>
                    </defs>
                </svg>
            </div>
            <h2>Pilih Semester</h2>
            <p>Pilih semester di atas untuk melihat penawaran mata kuliah dan menjalankan pengoptimal penjadwalan.</p>
        </section>
    
        </main>
    </div>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.4/dist/chart.umd.min.js"></script>
<style>

.archive-box {
    background: rgba(241, 245, 249, 0.5);
    border: 2px dashed #cbd5e1;
    border-radius: 12px;
    padding: 16px;
    margin-bottom: 24px;
    min-height: 100px;
    transition: all 0.2s;
}
.archive-box.drag-over {
    background: rgba(56, 189, 248, 0.1);
    border-color: #38bdf8;
}
.archive-list {
    display: flex;
    flex-wrap: wrap;
    gap: 8px;
}
.slot-cell.drag-over-valid {
    background: rgba(34, 197, 94, 0.2) !important;
}
.slot-cell.drag-over-invalid {
    background: rgba(239, 68, 68, 0.2) !important;
}
.slot-cell.slot-suggestion {
    background: rgba(34, 197, 94, 0.12) !important;
    box-shadow: inset 0 0 0 2px rgba(34, 197, 94, 0.4);
    border-radius: 6px;
    animation: pulse-suggestion 1.5s ease-in-out infinite;
}
@keyframes pulse-suggestion {
    0%, 100% { box-shadow: inset 0 0 0 2px rgba(34, 197, 94, 0.3); }
    50% { box-shadow: inset 0 0 0 2px rgba(34, 197, 94, 0.7), 0 0 8px rgba(34, 197, 94, 0.2); }
}
.slot-entry {
    cursor: grab;
    user-select: none;
}
.slot-entry:active {
    cursor: grabbing;
}
.slot-entry.dragging {
    opacity: 0.5;
}

/* Move Popup */
.move-popup {
    position: fixed;
    z-index: 9999;
    width: 320px;
    max-height: 420px;
    background: rgba(20, 20, 50, 0.96);
    backdrop-filter: blur(16px);
    border: 1px solid rgba(129, 140, 248, 0.25);
    border-radius: 14px;
    box-shadow: 0 12px 40px rgba(0,0,0,0.5), 0 0 0 1px rgba(129,140,248,0.1);
    overflow: hidden;
    display: flex;
    flex-direction: column;
    animation: popup-enter 0.2s ease-out;
}
@keyframes popup-enter {
    from { opacity: 0; transform: translateY(8px) scale(0.96); }
    to { opacity: 1; transform: translateY(0) scale(1); }
}
.move-popup-header {
    display: flex;
    justify-content: space-between;
    align-items: flex-start;
    padding: 14px 16px 10px;
    border-bottom: 1px solid rgba(129, 140, 248, 0.12);
}
.move-popup-close {
    background: none;
    border: none;
    color: #9898b8;
    font-size: 1.3rem;
    cursor: pointer;
    padding: 0 4px;
    line-height: 1;
    transition: color 0.15s;
}
.move-popup-close:hover { color: #f87171; }
.move-popup-label {
    padding: 8px 16px 4px;
    font-size: 0.75rem;
    color: #818cf8;
    font-weight: 600;
    text-transform: uppercase;
    letter-spacing: 0.5px;
}
.move-popup-empty {
    padding: 24px 16px;
    text-align: center;
    color: #9898b8;
    font-size: 0.85rem;
}
.move-popup-list {
    overflow-y: auto;
    max-height: 290px;
    padding: 4px 12px 12px;
}
.move-popup-day-group {
    font-size: 0.72rem;
    font-weight: 700;
    color: #c084fc;
    text-transform: uppercase;
    letter-spacing: 0.6px;
    padding: 8px 4px 4px;
    margin-top: 4px;
}
.move-popup-btn {
    display: flex;
    align-items: center;
    justify-content: space-between;
    width: 100%;
    padding: 8px 12px;
    margin: 3px 0;
    background: rgba(129, 140, 248, 0.06);
    border: 1px solid rgba(129, 140, 248, 0.12);
    border-radius: 8px;
    color: #e0e0f0;
    cursor: pointer;
    font-size: 0.82rem;
    transition: all 0.15s;
}
.move-popup-btn:hover {
    background: rgba(129, 140, 248, 0.18);
    border-color: rgba(129, 140, 248, 0.35);
    transform: translateX(2px);
}
.move-popup-btn-room {
    font-weight: 600;
    color: #818cf8;
}
.move-popup-btn-time {
    font-size: 0.78rem;
    opacity: 0.8;
}

/* Light theme overrides */
[data-theme="light"] .move-popup {
    background: rgba(255, 255, 255, 0.97);
    border-color: rgba(129, 140, 248, 0.2);
    box-shadow: 0 12px 40px rgba(0,0,0,0.12);
}
[data-theme="light"] .move-popup-btn {
    background: rgba(129, 140, 248, 0.06);
    color: #1e1e2e;
}
[data-theme="light"] .move-popup-btn:hover {
    background: rgba(129, 140, 248, 0.15);
}

</style>
<script src="http://localhost:5001/static/scheduling.js?v=3"></script>
<script>

    const themeToggle = document.getElementById('themeToggle');
    let currentTheme = localStorage.getItem('theme') || 'light';

    function applyTheme(theme) {
        document.documentElement.setAttribute('data-theme', theme);
        if (theme === 'light') {
            themeToggle.innerHTML = '<span>🌙</span> Mode Gelap';
        } else {
            themeToggle.innerHTML = '<span>☀️</span> Mode Terang';
        }
        localStorage.setItem('theme', theme);
    }

    applyTheme(currentTheme);

    themeToggle.addEventListener('click', () => {
        currentTheme = currentTheme === 'dark' ? 'light' : 'dark';
        applyTheme(currentTheme);
    });

    // P3 Import Logic
    const importP3Btn = document.getElementById('importP3Btn');
    const p3FileInput = document.getElementById('p3FileInput');
    if (importP3Btn && p3FileInput) {
        importP3Btn.addEventListener('click', () => {
            p3FileInput.click();
        });

        p3FileInput.addEventListener('change', async (e) => {
            if (!e.target.files.length) return;
            const file = e.target.files[0];
            const formData = new FormData();
            formData.append('file', file);
            
            importP3Btn.innerText = "Mengimpor...";
            importP3Btn.disabled = true;

            try {
                const res = await fetch('http://localhost:5001/api/form-p3/import', {
                    method: 'POST',
                    body: formData
                });
                const data = await res.json();
                if (data.status === 'success') {
                    alert(data.message + "\nBaris diabaikan: " + data.skipped);
                    if (typeof loadBatches === 'function') loadBatches();
                    else location.reload();
                } else {
                    alert("Error: " + data.message);
                }
            } catch (err) {
                alert("Gagal mengimpor file.");
                console.error(err);
            } finally {
                importP3Btn.innerHTML = '<svg width="14" height="14" viewBox="0 0 14 14" fill="none" style="margin-right: 4px; vertical-align: text-bottom;"><path d="M7 1v8M4 6l3-3 3 3M2 11h10" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"/></svg> Import';
                importP3Btn.disabled = false;
                p3FileInput.value = ''; // reset
            }
        });
    }

</script>
