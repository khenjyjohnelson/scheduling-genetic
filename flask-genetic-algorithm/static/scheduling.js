/* ============================================
   Scheduling Dashboard — App Logic
   ============================================ */

Chart.defaults.color = '#9898b8';
Chart.defaults.borderColor = 'rgba(129, 140, 248, 0.08)';
Chart.defaults.font.family = "'Inter', sans-serif";

let schedFitnessChart = null;
let currentSemesterId = null;
let currentBatchId = null;
let currentDataSource = 'p3'; // 'p3' or 'semester'
let lastGaResult = null;
let currentDragOfferingId = null;
let isScheduleSaved = false; // true when schedule is saved to DB (optimize mode)
let timetableRooms = {}; // global room map: room_id -> room_code

const DAY_NAMES = { 1: 'Senin', 2: 'Selasa', 3: 'Rabu', 4: 'Kamis', 5: 'Jumat' };
const ALLOC_LABELS = ['18.30–20.10', '20.20–22.00'];

// ============================================
// INIT
// ============================================
document.addEventListener('DOMContentLoaded', () => {
    loadSemesters();
    loadBatches();
    document.getElementById('semesterSelect')?.addEventListener('change', onSemesterChange);
    document.getElementById('batchSelect')?.addEventListener('change', onBatchChange);
    document.getElementById('dataSourceSelect')?.addEventListener('change', onDataSourceChange);
    document.getElementById('refreshFlaskBtn')?.addEventListener('click', refreshFlaskData);
});

// ============================================
// REFRESH FLASK DATA & SERVER
// ============================================
async function refreshFlaskData() {
    const refreshBtn = document.getElementById('refreshFlaskBtn');
    if (refreshBtn) {
        refreshBtn.disabled = true;
        refreshBtn.classList.add('btn-spinning');
    }

    try {
        // Trigger Flask server process restart on port 5001 if endpoint is available
        const restartUrl = (window.RESTART_FLASK_URL) 
            ? window.RESTART_FLASK_URL 
            : (!window.location.port || window.location.port !== '5001' 
                ? `${window.location.origin}${window.location.pathname.split('index.php')[0]}index.php/restart_flask` 
                : null);

        if (restartUrl) {
            await fetch(restartUrl).catch(err => console.log('Sent restart request to CI server:', err));
            // Allow 1.5 seconds for Flask to finish restarting process
            await new Promise(r => setTimeout(r, 1500));
        }

        await Promise.all([loadSemesters(), loadBatches()]);

        const source = document.getElementById('dataSourceSelect')?.value || 'p3';
        if (source === 'p3') {
            const batchSelect = document.getElementById('batchSelect');
            if (batchSelect && batchSelect.value) {
                await onBatchChange();
            }
        } else {
            const semesterSelect = document.getElementById('semesterSelect');
            if (semesterSelect && semesterSelect.value) {
                await onSemesterChange();
            }
        }
    } catch (err) {
        console.error('Failed to refresh/restart Flask server:', err);
    } finally {
        if (refreshBtn) {
            refreshBtn.disabled = false;
            refreshBtn.classList.remove('btn-spinning');
        }
    }
}

// ============================================
// LOAD SEMESTERS
// ============================================
async function loadSemesters() {
    try {
        const res = await fetch('http://localhost:5001/api/semesters');
        const semesters = await res.json();
        const select = document.getElementById('semesterSelect');
        if (!select) return;
        const prevValue = select.value;

        select.innerHTML = '<option value="">— Pilih Tahun Ajaran —</option>';

        semesters.forEach(s => {
            const opt = document.createElement('option');
            opt.value = s.id;
            opt.textContent = `${s.name}${s.is_active ? ' ✓' : ''}`;
            select.appendChild(opt);
        });

        if (prevValue && Array.from(select.options).some(o => o.value === prevValue)) {
            select.value = prevValue;
        }
    } catch (err) {
        console.error('Failed to load semesters:', err);
    }
}

// ============================================
// LOAD BATCHES (Form P3)
// ============================================
function formatBatchLabel(batchId, rowCount, index) {
    if (!batchId) return batchId;
    
    const regex = /^(?:p3_|manual_)?(\d{4})(\d{2})(\d{2})_(\d{2})(\d{2})(\d{2})_[a-f0-9]+$/i;
    const match = batchId.trim().match(regex);
    
    const countStr = (rowCount !== undefined && rowCount !== null) ? ` (${rowCount} baris)` : '';
    const latestStr = (index === 0) ? ' ✨ Terbaru' : '';

    if (match) {
        const [_, y, m, d, hh, mm, ss] = match;
        const monthNames = ['Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun', 'Jul', 'Agu', 'Sep', 'Okt', 'Nov', 'Des'];
        const monthName = monthNames[parseInt(m, 10) - 1] || m;
        const formattedDate = `${parseInt(d, 10)} ${monthName} ${y}, ${hh}:${mm}`;
        return `${formattedDate} (ID: ${batchId})${countStr}${latestStr}`;
    }
    return `ID: ${batchId}${countStr}${latestStr}`;
}

async function loadBatches() {
    try {
        const res = await fetch('http://localhost:5001/api/form-p3/batches');
        const batches = await res.json();
        const select = document.getElementById('batchSelect');
        if (!select) return;
        const prevValue = select.value;

        // Clear existing options except placeholder
        select.innerHTML = '<option value="">— Pilih Batch —</option>';

        batches.forEach((b, idx) => {
            const opt = document.createElement('option');
            opt.value = b.batch_id;
            opt.textContent = formatBatchLabel(b.batch_id, b.row_count, idx);
            select.appendChild(opt);
        });

        if (prevValue && Array.from(select.options).some(o => o.value === prevValue)) {
            select.value = prevValue;
        }
    } catch (err) {
        console.error('Failed to load batches:', err);
    }
}

// ============================================
// DATA SOURCE CHANGE
// ============================================
function onDataSourceChange() {
    const source = document.getElementById('dataSourceSelect').value;
    currentDataSource = source;

    document.getElementById('semesterSelectorWrap').style.display = source === 'semester' ? 'flex' : 'none';
    document.getElementById('batchSelectorWrap').style.display = source === 'p3' ? 'flex' : 'none';

    // Reset state
    currentSemesterId = null;
    currentBatchId = null;
    document.getElementById('semesterSelect').value = '';
    document.getElementById('batchSelect').value = '';
    document.getElementById('actionBar').style.display = 'none';
    document.getElementById('offeringsSection').style.display = 'none';
    document.getElementById('resultsSection').style.display = 'none';
    document.getElementById('emptyState').style.display = 'block';
}

// ============================================
// SEMESTER CHANGE
// ============================================
async function onSemesterChange() {
    const semId = document.getElementById('semesterSelect').value;
    if (!semId) {
        document.getElementById('actionBar').style.display = 'none';
        document.getElementById('offeringsSection').style.display = 'none';
        document.getElementById('resultsSection').style.display = 'none';
        document.getElementById('emptyState').style.display = 'block';
        return;
    }

    currentSemesterId = parseInt(semId);
    currentBatchId = null;
    document.getElementById('emptyState').style.display = 'none';
    document.getElementById('actionBar').style.display = 'flex';
    document.getElementById('resultsSection').style.display = 'none';

    await Promise.all([
        loadOfferings(currentSemesterId),
        loadScheduled(currentSemesterId),
    ]);
}

// ============================================
// BATCH CHANGE (Form P3)
// ============================================
async function onBatchChange() {
    const batchId = document.getElementById('batchSelect').value;
    if (!batchId) {
        document.getElementById('actionBar').style.display = 'none';
        document.getElementById('offeringsSection').style.display = 'none';
        document.getElementById('resultsSection').style.display = 'none';
        document.getElementById('emptyState').style.display = 'block';
        return;
    }

    currentBatchId = batchId;
    currentSemesterId = 0; // Dummy for URL compatibility
    document.getElementById('emptyState').style.display = 'none';
    document.getElementById('actionBar').style.display = 'flex';
    document.getElementById('resultsSection').style.display = 'none';

    // P3 doesn't have scheduled classes, so skip that
    document.getElementById('scheduledCount').querySelector('span').textContent = '0 Dijadwalkan';
    await loadOfferings(0, batchId);
}

// ============================================
// LOAD OFFERINGS
// ============================================
async function loadOfferings(semId, batchId = null) {
    try {
        let url = `/api/offerings/${semId}`;
        if (batchId) {
            url += `?batch_id=${encodeURIComponent(batchId)}`;
        }
        const res = await fetch(url);
        const offerings = await res.json();

        document.getElementById('offeringsCount').querySelector('span').textContent = `${offerings.length} Penawaran`;
        document.getElementById('offeringsSection').style.display = 'block';

        const tbody = document.getElementById('offeringsBody');
        tbody.innerHTML = '';

        offerings.forEach((o, idx) => {
            const tr = document.createElement('tr');
            tr.innerHTML = `
                <td>${idx + 1}</td>
                <td><span class="chromo-bits">${o.course_code}</span></td>
                <td>${o.course_name}</td>
                <td>${o.sks}</td>
                <td>${o.requires_lab ? '✓ Lab' : '-'}</td>
                <td>${o.lecturer_name}</td>
                <td>${o.section}</td>
                <td>${o.enrolled_students}</td>
            `;
            tbody.appendChild(tr);
        });
    } catch (err) {
        console.error('Failed to load offerings:', err);
    }
}

// ============================================
// LOAD CURRENT SCHEDULED
// ============================================
async function loadScheduled(semId) {
    try {
        const res = await fetch(`http://localhost:5001/api/scheduled/${semId}`);
        const scheduled = await res.json();
        document.getElementById('scheduledCount').querySelector('span').textContent = `${scheduled.length} Scheduled`;
    } catch (err) {
        console.error('Failed to load scheduled:', err);
    }
}

// ============================================
// RUN PREVIEW
// ============================================
async function runPreview() {
    if (!currentSemesterId && !currentBatchId) return;

    const btn = document.getElementById('btnPreview');
    btn.classList.add('loading');
    btn.innerHTML = '<span>Menjalankan GA...</span>';

    try {
        const config = getGAConfig();
        const res = await fetch(`http://localhost:5001/api/schedule/preview/${currentSemesterId}`, {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify(config),
        });
        const data = await res.json();

        if (data.status === 'error') {
            showBanner('error', data.message);
            return;
        }

        lastGaResult = data;
        isScheduleSaved = false;
        renderResults(data, false);
        showBanner('success', `Penyusunan Sementara selesai! Skor Kualitas: ${data.fitness_score}/${data.max_fitness}, ${data.offerings_count} penawaran dijadwalkan.`);
    } catch (err) {
        console.error('Preview failed:', err);
        showBanner('error', 'Gagal menyusun jadwal sementara. Periksa server.');
    } finally {
        btn.classList.remove('loading');
        btn.innerHTML = '<svg width="18" height="18" viewBox="0 0 18 18" fill="none"><circle cx="9" cy="9" r="6.5" stroke="currentColor" stroke-width="1.5"/><circle cx="9" cy="9" r="2.5" fill="currentColor"/></svg> Buat Jadwal Sementara';
    }
}

// ============================================
// RUN OPTIMIZE
// ============================================
async function runOptimize() {
    if (!currentSemesterId && !currentBatchId) return;

    // Show confirmation dialog
    showConfirmDialog(
        'Terapkan & Simpan Jadwal?',
        'Tindakan ini akan menjalankan Sistem Penyusunan dan MENIMPA jadwal kelas apa pun yang ada (menghapus yang lama, menyimpan yang baru) untuk semester yang dipilih. Apakah Anda yakin?',
        async () => {
            const btn = document.getElementById('btnOptimize');
            btn.classList.add('loading');
            btn.innerHTML = '<span>Menyusun...</span>';

            try {
                const config = getGAConfig();
                const res = await fetch(`http://localhost:5001/api/schedule/optimize/${currentSemesterId}`, {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/json' },
                    body: JSON.stringify(config),
                });
                const data = await res.json();

                if (data.status === 'error') {
                    showBanner('error', data.message);
                    return;
                }

                lastGaResult = data;
                isScheduleSaved = true;
                renderResults(data, true);
                showBanner('success',
                    `Jadwal disimpan! ${data.assigned} ditugaskan, ${data.failed} gagal. Skor Kualitas: ${data.fitness_score}/${data.max_fitness}`
                );

                // Refresh scheduled count
                await loadScheduled(currentSemesterId);
            } catch (err) {
                console.error('Optimize failed:', err);
                showBanner('error', 'Gagal menjalankan penyusunan jadwal. Periksa server.');
            } finally {
                btn.classList.remove('loading');
                btn.innerHTML = '<svg width="18" height="18" viewBox="0 0 18 18" fill="none"><path d="M5 3l10 6-10 6V3z" fill="currentColor"/></svg> Terapkan Jadwal';
            }
        }
    );
}

// ============================================
// EXPORT TO EXCEL
// ============================================
async function exportExcel() {
    if (currentSemesterId === null || !lastGaResult || !lastGaResult.schedule) {
        showBanner('warning', 'Tidak ada hasil jadwal untuk diekspor. Buat Jadwal Sementara atau Terapkan Jadwal terlebih dahulu.');
        return;
    }

    const btn = document.getElementById('btnExport');
    btn.classList.add('loading');
    btn.innerHTML = '<span>Mengekspor...</span>';

    try {
        const res = await fetch(`http://localhost:5001/api/schedule/export/${currentSemesterId}`, {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ schedule: lastGaResult.schedule }),
        });

        if (!res.ok) {
            const errData = await res.json();
            showBanner('error', errData.message || 'Ekspor gagal.');
            return;
        }

        // Download the blob as file
        const blob = await res.blob();
        const url = window.URL.createObjectURL(blob);
        const a = document.createElement('a');
        a.href = url;

        // Extract filename from Content-Disposition header
        const disposition = res.headers.get('Content-Disposition');
        let filename = 'Jadwal Kuliah.xlsx';
        if (disposition) {
            const match = disposition.match(/filename\*?=(?:UTF-8''|"?)([^";]+)/);
            if (match) filename = decodeURIComponent(match[1].replace(/"/g, ''));
        }

        a.download = filename;
        document.body.appendChild(a);
        a.click();
        window.URL.revokeObjectURL(url);
        a.remove();

        showBanner('success', `Excel berhasil diekspor: ${filename}`);
    } catch (err) {
        console.error('Export failed:', err);
        showBanner('error', 'Gagal mengekspor jadwal.');
    } finally {
        btn.classList.remove('loading');
        btn.innerHTML = '<svg width="18" height="18" viewBox="0 0 18 18" fill="none"><path d="M9 2v10M9 12l-3-3M9 12l3-3M4 16h10" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"/></svg> Ekspor Excel';
    }
}

// ============================================
// GET CONFIG
// ============================================
function getGAConfig() {
    const config = {
        population_size: parseInt(document.getElementById('cfgPopulation').value) || 100,
        generations: parseInt(document.getElementById('cfgGenerations').value) || 150,
        mutation_rate: parseFloat(document.getElementById('cfgMutation').value) || 0.2,
        elitism_count: parseInt(document.getElementById('cfgElitism').value) || 10,
    };
    // Include batch_id when using Form P3 data source
    if (currentBatchId) {
        config.batch_id = currentBatchId;
    }
    return config;
}

// ============================================
// RENDER RESULTS
// ============================================
function renderResults(data, isSaved) {
    document.getElementById('resultsSection').style.display = 'block';

    // Show export button
    document.getElementById('exportBar').style.display = 'flex';

    // Stats
    document.getElementById('sFitness').textContent = `${data.fitness_score} / ${data.max_fitness}`;
    document.getElementById('sAssigned').textContent = isSaved ? data.assigned : data.offerings_count;
    document.getElementById('sConflicts').textContent = data.conflicts || 0;
    document.getElementById('sGenerations').textContent = data.converged_at ? `${data.converged_at} (converged)` : data.total_generations;

    renderFitnessChart(data.history);
    renderTimetable(data.schedule);
    renderScheduleTable(data.schedule);

    // Global Recommendations
    const recPanel = document.getElementById('recommendationsCard');
    const recList = document.getElementById('recommendationsList');
    if (data.global_recommendations && data.global_recommendations.length > 0) {
        recPanel.style.display = 'block';
        recList.innerHTML = data.global_recommendations.map(r => `<li>${r}</li>`).join('');
    } else {
        recPanel.style.display = 'none';
        recList.innerHTML = '';
    }

    // Scroll to results
    document.getElementById('resultsSection').scrollIntoView({ behavior: 'smooth', block: 'start' });
}

// ============================================
// FITNESS CHART
// ============================================
function renderFitnessChart(history) {
    const ctx = document.getElementById('schedFitnessChart').getContext('2d');
    if (schedFitnessChart) schedFitnessChart.destroy();

    schedFitnessChart = new Chart(ctx, {
        type: 'line',
        data: {
            labels: history.map(h => h.generation),
            datasets: [
                {
                    label: 'Skor Kualitas Terbaik',
                    data: history.map(h => h.best_fitness),
                    borderColor: '#818cf8',
                    backgroundColor: 'rgba(129, 140, 248, 0.1)',
                    borderWidth: 2.5,
                    fill: true,
                    tension: 0.3,
                    pointRadius: 2,
                    pointHoverRadius: 5,
                },
                {
                    label: 'Skor Kualitas Rata-rata',
                    data: history.map(h => h.avg_fitness),
                    borderColor: '#c084fc',
                    borderWidth: 1.5,
                    fill: false,
                    tension: 0.3,
                    pointRadius: 1,
                    borderDash: [5, 3],
                },
                {
                    label: 'Skor Kualitas Terburuk',
                    data: history.map(h => h.worst_fitness),
                    borderColor: '#f472b6',
                    borderWidth: 1,
                    fill: false,
                    tension: 0.3,
                    pointRadius: 0,
                    borderDash: [2, 4],
                },
            ],
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            interaction: { mode: 'index', intersect: false },
            plugins: {
                legend: {
                    position: 'top',
                    labels: { usePointStyle: true, pointStyle: 'circle', padding: 20, font: { size: 12 } },
                },
                tooltip: {
                    backgroundColor: 'rgba(15, 15, 46, 0.95)',
                    borderColor: 'rgba(129, 140, 248, 0.3)',
                    borderWidth: 1,
                    cornerRadius: 8,
                },
            },
            scales: {
                x: {
                    title: { display: true, text: 'Iterasi', font: { size: 12, weight: 500 } },
                    grid: { display: false },
                },
                y: {
                    title: { display: true, text: 'Skor', font: { size: 12, weight: 500 } },
                    grid: { color: 'rgba(129, 140, 248, 0.06)' },
                    suggestedMin: 0,
                    suggestedMax: 1050,
                },
            },
        },
    });
}

// ============================================
// TIMETABLE GRID
// ============================================
function renderTimetable(schedule) {
    const wrapper = document.getElementById('timetableWrapper');
    const archiveList = document.getElementById('archiveList');

    const grid = {};
    const rooms = {};
    const archivedEntries = [];
    
    for (let d = 1; d <= 5; d++) {
        grid[d] = {};
    }

    const roomColors = {};
    let colorIdx = 0;

    schedule.forEach(entry => {
        if (!entry.room_id || entry.room_id === 0 || !entry.day || entry.day === 0) {
            archivedEntries.push(entry);
            return;
        }
        
        if (!roomColors[entry.room_id]) {
            roomColors[entry.room_id] = colorIdx % 8;
            colorIdx++;
            rooms[entry.room_id] = entry.room_code;
        }
        if (!grid[entry.day][entry.room_id]) {
            grid[entry.day][entry.room_id] = [];
        }
        
        grid[entry.day][entry.room_id].push({
            ...entry,
            colorClass: `color-${roomColors[entry.room_id]}`,
        });
    });

    // Sync to global for the move popup
    timetableRooms = { ...rooms };

    // Render Archive
    archiveList.innerHTML = '';
    archivedEntries.forEach(entry => {
        const sksInfo = entry.sks > 1 ? ` (${entry.sks} SKS)` : '';
        const el = document.createElement('div');
        el.className = 'slot-entry color-0';
        el.style.padding = '8px 12px';
        el.style.borderRadius = '6px';
        el.draggable = true;
        el.ondragstart = (e) => handleDragStart(e, entry.offering_id);
        el.ondragend = handleDragEnd;
        el.innerHTML = `
            <div style="font-size: 0.8rem; font-weight: 600;">${entry.course_name}</div>
            <div style="font-size: 0.75rem;">${entry.course_code}${sksInfo} · ${entry.section || '-'}</div>
            <div style="font-size: 0.7rem; opacity: 0.75;">${entry.lecturer_name}</div>
        `;
        archiveList.appendChild(el);
    });

    let html = '<table class="timetable"><thead><tr><th>Hari</th><th>Ruangan</th>';
    for (let s = 0; s < ALLOC_LABELS.length; s++) {
        html += `<th class="slot-header">Sesi ${s+1}<br><small>${ALLOC_LABELS[s]}</small></th>`;
    }
    html += '</tr></thead><tbody>';

    // Collect ALL room IDs used anywhere in the schedule (stable across days)
    const allRoomIds = Object.keys(rooms).sort((a,b) => rooms[a].localeCompare(rooms[b]));

    for (let d = 1; d <= 5; d++) {
        allRoomIds.forEach((roomId, idx) => {
            html += '<tr>';
            if (idx === 0) {
                html += `<th class="day-header" rowspan="${allRoomIds.length}">${DAY_NAMES[d]}</th>`;
            }
            html += `<td style="font-weight: 600; font-size: 0.8rem; text-align: center; vertical-align: middle; background: rgba(129, 140, 248, 0.05);">${rooms[roomId]}</td>`;
            
            const entries = (grid[d][roomId] || []);
            entries.sort((a, b) => a.start_allocation - b.start_allocation);
            
            let s = 0;
            while (s < ALLOC_LABELS.length) {
                const entry = entries.find(e => e.start_allocation === s);
                if (entry) {
                    const span = Math.max(1, Math.min(Math.max(1, Math.ceil(entry.sks / 2)), ALLOC_LABELS.length - s));
                    const sksInfo = entry.sks > 1 ? ` (${entry.sks} SKS)` : '';
                    const conflictClass = entry.is_conflicting ? 'conflicting-slot' : '';
                    html += `<td colspan="${span}">
                        <div class="slot-cell" style="height: 100%;">
                            <div class="slot-entry ${entry.colorClass} ${conflictClass}" style="height: 100%; display: flex; flex-direction: column; justify-content: center;" title="${entry.course_name} — ${entry.lecturer_name} — ${entry.room_code}${sksInfo}" draggable="true" ondragstart="handleDragStart(event, ${entry.offering_id})" ondragend="handleDragEnd(event)" onclick="showMovePopup(event, ${entry.offering_id})">
                                <span class="entry-course" style="font-size: 0.8rem;">${entry.course_name}</span>
                                <span class="entry-meta">${entry.course_code}${sksInfo} · ${entry.section || '-'}</span>
                                <span class="entry-meta" style="opacity: 0.75;">${entry.lecturer_name}</span>
                            </div>
                        </div>
                    </td>`;
                    s += span;
                } else {
                    html += `<td><div class="slot-cell empty-slot" data-day="${d}" data-room="${roomId}" data-slot="${s}" ondragover="handleDragOverSlot(event, ${d}, ${roomId}, ${s})" ondragleave="handleDragLeaveSlot(event)" ondrop="handleDropSlot(event, ${d}, ${roomId}, ${s})"></div></td>`;
                    s++;
                }
            }
            html += '</tr>';
        });
    }

    html += '</tbody></table>';
    wrapper.innerHTML = html;
}
// ============================================
// SCHEDULE TABLE — SORTING & FILTERING
// ============================================
let currentSortKey = 'course_name';
let currentSortDir = 'asc';

function sortScheduleTable(key) {
    if (currentSortKey === key) {
        currentSortDir = currentSortDir === 'asc' ? 'desc' : 'asc';
    } else {
        currentSortKey = key;
        currentSortDir = 'asc';
    }

    // Update arrow indicators in header
    document.querySelectorAll('#scheduleTable th.sortable .sort-arrow').forEach(el => {
        el.textContent = '';
    });
    const activeHeader = document.querySelector(`#scheduleTable th[data-sort-key="${key}"] .sort-arrow`);
    if (activeHeader) {
        activeHeader.textContent = currentSortDir === 'asc' ? '▲' : '▼';
    }

    applyTableFilters();
}

function applyTableFilters() {
    if (!lastGaResult || !lastGaResult.schedule) return;

    const filterVal = document.getElementById('filterConflict')?.value || 'all';
    const searchVal = (document.getElementById('searchSchedule')?.value || '').toLowerCase().trim();

    let filtered = [...lastGaResult.schedule];

    // Apply conflict filter
    if (filterVal === 'conflict') {
        filtered = filtered.filter(e => e.is_conflicting);
    } else if (filterVal === 'ok') {
        filtered = filtered.filter(e => !e.is_conflicting);
    }

    // Apply search filter
    if (searchVal) {
        filtered = filtered.filter(e => {
            return (e.course_code || '').toLowerCase().includes(searchVal)
                || (e.course_name || '').toLowerCase().includes(searchVal)
                || (e.lecturer_name || '').toLowerCase().includes(searchVal)
                || (e.room_code || '').toLowerCase().includes(searchVal)
                || (e.section || '').toLowerCase().includes(searchVal)
                || (e.day_name || '').toLowerCase().includes(searchVal);
        });
    }

    // Apply sort
    const key = currentSortKey;
    const dir = currentSortDir === 'asc' ? 1 : -1;

    filtered.sort((a, b) => {
        let va = a[key];
        let vb = b[key];
        if (typeof va === 'number' && typeof vb === 'number') {
            return (va - vb) * dir;
        }
        va = String(va || '').toLowerCase();
        vb = String(vb || '').toLowerCase();
        return va.localeCompare(vb) * dir;
    });

    renderScheduleTableRows(filtered);
}

function renderScheduleTable(schedule) {
    // Reset sort state
    currentSortKey = 'course_name';
    currentSortDir = 'asc';

    // Reset filter/search UI
    const filterEl = document.getElementById('filterConflict');
    const searchEl = document.getElementById('searchSchedule');
    if (filterEl) filterEl.value = 'all';
    if (searchEl) searchEl.value = '';

    // Reset arrow indicators
    document.querySelectorAll('#scheduleTable th.sortable .sort-arrow').forEach(el => {
        el.textContent = '';
    });
    const defaultHeader = document.querySelector('#scheduleTable th[data-sort-key="course_name"] .sort-arrow');
    if (defaultHeader) defaultHeader.textContent = '▲';

    applyTableFilters();
}

function renderScheduleTableRows(sorted) {
    const tbody = document.getElementById('scheduleBody');
    tbody.innerHTML = '';

    sorted.forEach(entry => {
        const tr = document.createElement('tr');
        if (entry.is_conflicting) {
            tr.style.backgroundColor = 'rgba(239, 68, 68, 0.1)';
        }
        
        let reasonsHtml = '-';
        if (entry.is_conflicting && entry.conflict_reasons && entry.conflict_reasons.length > 0) {
            reasonsHtml = `<ul style="margin:0; padding-left:16px; color:#b91c1c; font-size:0.85rem;">
                ${entry.conflict_reasons.map(r => `<li>${r}</li>`).join('')}
            </ul>`;
        }

        tr.innerHTML = `
            <td><span class="chromo-bits">${entry.course_code}</span> ${entry.course_name}</td>
            <td>${entry.sks}</td>
            <td>${entry.section}</td>
            <td>${entry.lecturer_name}</td>
            <td>${entry.room_code}</td>
            <td><span class="day-badge">${entry.day_name}</span></td>
            <td><span class="slot-range">${entry.start_allocation + 1}–${entry.end_allocation + 1}</span></td>
            <td>${entry.enrolled_students}</td>
            <td>${reasonsHtml}</td>
        `;
        tbody.appendChild(tr);
    });
}

// ============================================
// HELPERS
// ============================================
function showBanner(type, message) {
    // Remove existing banners
    document.querySelectorAll('.status-banner').forEach(b => b.remove());

    const banner = document.createElement('div');
    banner.className = `status-banner ${type}`;
    banner.innerHTML = `<span>${message}</span>`;

    const results = document.getElementById('resultsSection');
    results.parentNode.insertBefore(banner, results);

    // Auto-remove after 8s
    setTimeout(() => banner.remove(), 8000);
}

function showConfirmDialog(title, message, onConfirm) {
    const overlay = document.createElement('div');
    overlay.className = 'save-confirm';
    overlay.innerHTML = `
        <div class="save-confirm-box">
            <h3>${title}</h3>
            <p>${message}</p>
            <div class="confirm-actions">
                <button class="btn-cancel" id="confirmCancel">Batal</button>
                <button class="btn-confirm-yes" id="confirmYes">
                    Ya, Terapkan
                </button>
            </div>
        </div>
    `;

    document.body.appendChild(overlay);

    document.getElementById('confirmCancel').onclick = () => overlay.remove();
    document.getElementById('confirmYes').onclick = () => {
        overlay.remove();
        onConfirm();
    };
    overlay.addEventListener('click', (e) => {
        if (e.target === overlay) overlay.remove();
    });
}


// ============================================
// DRAG AND DROP HANDLERS
// ============================================

function handleDragStart(e, offeringId) {
    currentDragOfferingId = offeringId;
    e.target.classList.add('dragging');
    highlightValidSlots(offeringId);
}

function handleDragEnd(e) {
    e.target.classList.remove('dragging');
    currentDragOfferingId = null;
    clearSlotHighlights();
    const archiveBox = document.getElementById('archiveBox');
    if (archiveBox) archiveBox.classList.remove('drag-over');
}

function highlightValidSlots(offeringId) {
    // Show green glow on all valid empty slots as suggestions
    document.querySelectorAll('.slot-cell.empty-slot').forEach(el => {
        const day = parseInt(el.dataset.day);
        const roomId = parseInt(el.dataset.room);
        const slot = parseInt(el.dataset.slot);
        if (checkSlotValid(offeringId, day, roomId, slot)) {
            el.classList.add('slot-suggestion');
        }
    });
}

function clearSlotHighlights() {
    document.querySelectorAll('.slot-cell').forEach(el => {
        el.classList.remove('drag-over-valid');
        el.classList.remove('drag-over-invalid');
        el.classList.remove('slot-suggestion');
    });
}

function handleDragOverSlot(e, day, roomId, slot) {
    const cell = e.currentTarget;
    if (currentDragOfferingId === null) return;
    
    // Check if valid
    const isValid = checkSlotValid(currentDragOfferingId, day, roomId, slot);
    if (isValid) {
        e.preventDefault(); // Only allow drop on valid slots
        cell.classList.add('drag-over-valid');
        cell.classList.remove('drag-over-invalid');
    } else {
        cell.classList.add('drag-over-invalid');
        cell.classList.remove('drag-over-valid');
    }
}

function handleDragLeaveSlot(e) {
    e.currentTarget.classList.remove('drag-over-valid');
    e.currentTarget.classList.remove('drag-over-invalid');
}

function handleDropSlot(e, day, roomId, slot) {
    e.preventDefault();
    e.currentTarget.classList.remove('drag-over-valid');
    e.currentTarget.classList.remove('drag-over-invalid');
    
    if (currentDragOfferingId === null) return;
    
    // Only allow drop on valid slots
    if (!checkSlotValid(currentDragOfferingId, day, roomId, slot)) {
        showBanner('warning', '⚠️ Tidak bisa dipindahkan ke sini — terdapat bentrok ruangan, dosen, atau kelompok mahasiswa.');
        return;
    }
    
    updateScheduleEntry(currentDragOfferingId, day, roomId, slot);
}

function handleDragOverArchive(e) {
    e.preventDefault();
    const archiveBox = document.getElementById('archiveBox');
    if (archiveBox) archiveBox.classList.add('drag-over');
}

function handleDropArchive(e) {
    e.preventDefault();
    const archiveBox = document.getElementById('archiveBox');
    if (archiveBox) archiveBox.classList.remove('drag-over');
    
    if (currentDragOfferingId === null) return;
    
    updateScheduleEntry(currentDragOfferingId, 0, 0, 0);
}

function checkSlotValid(offeringId, day, roomId, slot) {
    if (!lastGaResult || !lastGaResult.schedule) return false;
    const schedule = lastGaResult.schedule;
    const entry = schedule.find(e => e.offering_id == offeringId);
    if (!entry) return false;
    
    const duration = Math.max(1, Math.ceil(entry.sks / 2));
    if (slot + duration > ALLOC_LABELS.length) return false; // Exceeds day limits
    
    for (let s = 0; s < duration; s++) {
        const checkSlot = slot + s;
        
        // Check room conflict (skip unscheduled entries)
        const roomConflict = schedule.find(e => {
            if (e.offering_id == offeringId) return false;
            if (!e.day || e.day === 0 || !e.room_id || e.room_id === 0) return false;
            return e.room_id == roomId && e.day == day && e.start_allocation <= checkSlot && e.end_allocation >= checkSlot;
        });
        if (roomConflict) return false;
        
        // Check lecturer conflict (skip unscheduled entries)
        const lecConflict = schedule.find(e => {
            if (e.offering_id == offeringId) return false;
            if (!e.day || e.day === 0 || !e.room_id || e.room_id === 0) return false;
            return e.lecturer_id === entry.lecturer_id && e.day == day && e.start_allocation <= checkSlot && e.end_allocation >= checkSlot;
        });
        if (lecConflict) return false;
        
        // Check section (student group) conflict — uses shared checkSectionConflict
        if (entry.section && entry.section !== '-') {
            const sectionConflict = schedule.find(e => {
                if (e.offering_id == offeringId) return false;
                if (!e.day || e.day === 0 || !e.room_id || e.room_id === 0) return false;
                if (e.day != day) return false;
                if (e.start_allocation > checkSlot || e.end_allocation < checkSlot) return false;
                if (!e.section || e.section === '-') return false;
                
                return checkSectionConflict(entry.section, e.section);
            });
            if (sectionConflict) return false;
        }
    }
    return true;
}

function updateScheduleEntry(offeringId, day, roomId, slot) {
    if (!lastGaResult || !lastGaResult.schedule) return;
    
    const entry = lastGaResult.schedule.find(e => e.offering_id == offeringId);
    if (entry) {
        const oldDay = entry.day;
        const oldRoom = entry.room_id;
        const oldSlot = entry.start_allocation;
        
        entry.day = day;
        entry.room_id = roomId;
        entry.start_allocation = slot;
        const duration = Math.max(1, Math.ceil(entry.sks / 2));
        entry.end_allocation = slot + duration - 1;
        
        // Sync day_name so the schedule table renders correctly
        entry.day_name = DAY_NAMES[day] || '';
        
        // Sync room_code from the global room map
        if (roomId && timetableRooms[roomId]) {
            entry.room_code = timetableRooms[roomId];
        } else if (!roomId || roomId === 0) {
            entry.room_code = '';
        }
        
        // If in saved mode, persist to DB
        if (isScheduleSaved) {
            persistMoveToDb(offeringId, day, roomId, slot, oldDay, oldRoom, oldSlot);
        }
        
        // Trigger backend validation to get new conflicts and stats
        validateScheduleWithBackend();
    }
}

async function persistMoveToDb(offeringId, day, roomId, slot, oldDay, oldRoom, oldSlot) {
    const semesterId = document.getElementById('semesterSelect').value;
    if (!semesterId) return;
    
    try {
        const res = await fetch(`http://localhost:5001/api/schedule/move/${semesterId}`, {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({
                offering_id: offeringId,
                day: day,
                room_id: roomId,
                slot: slot,
            })
        });
        const data = await res.json();
        if (data.status === 'success') {
            showBanner('success', `✅ ${data.message}`);
        } else {
            showBanner('error', `❌ Gagal menyimpan: ${data.message}`);
            // Revert the move in memory
            const entry = lastGaResult.schedule.find(e => e.offering_id == offeringId);
            if (entry) {
                entry.day = oldDay;
                entry.room_id = oldRoom;
                entry.start_allocation = oldSlot;
                const duration = Math.max(1, Math.ceil(entry.sks / 2));
                entry.end_allocation = oldSlot + duration - 1;
                validateScheduleWithBackend();
            }
        }
    } catch (err) {
        console.error('Failed to persist move:', err);
        showBanner('error', 'Gagal menyimpan perubahan ke database.');
    }
}

async function validateScheduleWithBackend() {
    const semesterId = document.getElementById('semesterSelect').value;
    if (!semesterId || !isScheduleSaved) {
        // Draft mode local validation
        recalculateLocalConflicts();
        renderTimetable(lastGaResult.schedule);
        renderScheduleTable(lastGaResult.schedule);
        return;
    }
    
    if (!lastGaResult || !lastGaResult.schedule) return;
    
    try {
        const res = await fetch(`http://localhost:5001/api/schedule/validate/${semesterId}`, {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ schedule: lastGaResult.schedule })
        });
        
        const data = await res.json();
        if (data.status === 'success') {
            lastGaResult = data;
            
            // Re-render UI
            document.getElementById('sFitness').textContent = data.fitness_score;
            document.getElementById('sConflicts').textContent = data.conflicts;
            
            renderTimetable(data.schedule);
            renderScheduleTable(data.schedule);
            
            const recPanel = document.getElementById('recommendationsCard');
            const recList = document.getElementById('recommendationsList');
            if (data.global_recommendations && data.global_recommendations.length > 0) {
                recPanel.style.display = 'block';
                recList.innerHTML = data.global_recommendations.map(r => `<li>${r}</li>`).join('');
            } else {
                recPanel.style.display = 'none';
                recList.innerHTML = '';
            }
        }
    } catch (e) {
        console.error('Failed to validate schedule:', e);
    }
}

// ============================================
// MOVE POPUP — Click-based alternative to drag
// ============================================
function showMovePopup(e, offeringId) {
    e.stopPropagation();
    
    // Remove any existing popup
    closeMovePopup();
    
    if (!lastGaResult || !lastGaResult.schedule) return;
    const entry = lastGaResult.schedule.find(en => en.offering_id == offeringId);
    if (!entry) return;
    
    // Find all valid slots
    const validSlots = [];
    const roomIds = Object.keys(timetableRooms);
    
    for (let d = 1; d <= 5; d++) {
        for (const rid of roomIds) {
            const roomId = parseInt(rid);
            for (let s = 0; s < ALLOC_LABELS.length; s++) {
                if (d == entry.day && roomId == entry.room_id && s == entry.start_allocation) continue; // skip current
                if (checkSlotValid(offeringId, d, roomId, s)) {
                    validSlots.push({ day: d, roomId, slot: s });
                }
            }
        }
    }
    
    // Build popup
    const popup = document.createElement('div');
    popup.id = 'movePopup';
    popup.className = 'move-popup';
    
    const sksInfo = entry.sks > 1 ? ` (${entry.sks} SKS)` : '';
    const conflictBadge = entry.is_conflicting 
        ? '<span style="background: rgba(239,68,68,0.2); color: #f87171; padding: 2px 8px; border-radius: 4px; font-size: 0.7rem; margin-left: 8px;">⚠ Bentrok</span>' 
        : '<span style="background: rgba(34,197,94,0.2); color: #4ade80; padding: 2px 8px; border-radius: 4px; font-size: 0.7rem; margin-left: 8px;">✓ OK</span>';
    
    let html = `
        <div class="move-popup-header">
            <div>
                <div style="font-weight: 700; font-size: 0.9rem;">${entry.course_name}${conflictBadge}</div>
                <div style="font-size: 0.78rem; opacity: 0.7; margin-top: 2px;">${entry.course_code}${sksInfo} · ${entry.section || '-'} · ${entry.lecturer_name}</div>
                <div style="font-size: 0.75rem; opacity: 0.6; margin-top: 2px;">📍 ${DAY_NAMES[entry.day] || '?'}, ${timetableRooms[entry.room_id] || '?'}, Sesi ${entry.start_allocation + 1}</div>
            </div>
            <button class="move-popup-close" onclick="closeMovePopup()">&times;</button>
        </div>
    `;
    
    if (validSlots.length === 0) {
        html += '<div class="move-popup-empty">Tidak ada slot yang tersedia tanpa bentrok.</div>';
    } else {
        html += `<div class="move-popup-label">${validSlots.length} slot tersedia:</div>`;
        html += '<div class="move-popup-list">';
        
        // Group by day for readability
        for (let d = 1; d <= 5; d++) {
            const daySlots = validSlots.filter(v => v.day === d);
            if (daySlots.length === 0) continue;
            
            html += `<div class="move-popup-day-group">${DAY_NAMES[d]}</div>`;
            daySlots.forEach(v => {
                html += `
                    <button class="move-popup-btn" onclick="executeMoveFromPopup(${offeringId}, ${v.day}, ${v.roomId}, ${v.slot})">
                        <span class="move-popup-btn-room">${timetableRooms[v.roomId] || 'R' + v.roomId}</span>
                        <span class="move-popup-btn-time">${ALLOC_LABELS[v.slot]}</span>
                    </button>
                `;
            });
        }
        html += '</div>';
    }
    
    popup.innerHTML = html;
    document.body.appendChild(popup);
    
    // Position near click
    const rect = e.target.closest('.slot-entry').getBoundingClientRect();
    const popupMaxWidth = 340;
    let left = rect.right + 8;
    let top = rect.top;
    
    // If it goes off-screen right, put it on the left
    if (left + popupMaxWidth > window.innerWidth) {
        left = rect.left - popupMaxWidth - 8;
    }
    // If off-screen left, center it
    if (left < 8) {
        left = Math.max(8, (window.innerWidth - popupMaxWidth) / 2);
    }
    // Keep within vertical bounds
    top = Math.max(8, Math.min(top, window.innerHeight - 400));
    
    popup.style.left = `${left}px`;
    popup.style.top = `${top}px`;
    
    // Close on outside click
    setTimeout(() => {
        document.addEventListener('click', closeMovePopupOnOutside);
    }, 10);
}

function closeMovePopup() {
    const existing = document.getElementById('movePopup');
    if (existing) existing.remove();
    document.removeEventListener('click', closeMovePopupOnOutside);
}

function closeMovePopupOnOutside(e) {
    const popup = document.getElementById('movePopup');
    if (popup && !popup.contains(e.target)) {
        closeMovePopup();
    }
}

function executeMoveFromPopup(offeringId, day, roomId, slot) {
    closeMovePopup();
    updateScheduleEntry(offeringId, day, roomId, slot);
}

function checkSectionConflict(entrySection, otherSection) {
    // Exact same section
    if (entrySection === otherSection) return true;
    
    // Check parent-child section relationships
    const entryBase = entrySection.split('.')[0].split('-')[0];
    const otherBase = otherSection.split('.')[0].split('-')[0];
    
    // Same base group = potential conflict
    if (entryBase === otherBase) return true;
    // One is parent of the other (dot separator)
    if (entrySection.startsWith(otherSection + '.') || otherSection.startsWith(entrySection + '.')) return true;
    // One is parent of the other (hyphen separator)
    if (entrySection.startsWith(otherSection + '-') || otherSection.startsWith(entrySection + '-')) return true;
    
    return false;
}

function recalculateLocalConflicts() {
    if (!lastGaResult || !lastGaResult.schedule) return;
    const schedule = lastGaResult.schedule;
    let conflictCount = 0;
    
    schedule.forEach(entry => {
        entry.is_conflicting = false;
        entry.conflict_reasons = [];
        
        // Skip unscheduled/archived entries
        if (!entry.day || entry.day === 0 || !entry.room_id || entry.room_id === 0) {
            return;
        }
        
        const duration = Math.max(1, Math.ceil(entry.sks / 2));
        const reasons = new Set();
        
        for (let s = 0; s < duration; s++) {
            const checkSlot = entry.start_allocation + s;
            
            // Check room conflict
            const roomConflict = schedule.find(e => {
                if (e.offering_id == entry.offering_id) return false;
                if (!e.day || e.day === 0 || !e.room_id || e.room_id === 0) return false;
                return e.room_id == entry.room_id && e.day == entry.day && e.start_allocation <= checkSlot && e.end_allocation >= checkSlot;
            });
            if (roomConflict) {
                entry.is_conflicting = true;
                reasons.add(`Bentrok ruangan ${entry.room_code || timetableRooms[entry.room_id] || ''} dengan ${roomConflict.course_name} (${roomConflict.section || '-'})`);
            }
            
            // Check lecturer conflict
            const lecConflict = schedule.find(e => {
                if (e.offering_id == entry.offering_id) return false;
                if (!e.day || e.day === 0 || !e.room_id || e.room_id === 0) return false;
                return e.lecturer_id === entry.lecturer_id && e.day == entry.day && e.start_allocation <= checkSlot && e.end_allocation >= checkSlot;
            });
            if (lecConflict) {
                entry.is_conflicting = true;
                reasons.add(`Bentrok dosen ${entry.lecturer_name} dengan ${lecConflict.course_name} (${lecConflict.section || '-'})`);
            }
            
            // Check section (student group) conflict — using the same logic as checkSlotValid
            if (entry.section && entry.section !== '-') {
                const sectionConflict = schedule.find(e => {
                    if (e.offering_id == entry.offering_id) return false;
                    if (!e.day || e.day === 0 || !e.room_id || e.room_id === 0) return false;
                    if (e.day != entry.day) return false;
                    if (e.start_allocation > checkSlot || e.end_allocation < checkSlot) return false;
                    if (!e.section || e.section === '-') return false;
                    
                    return checkSectionConflict(entry.section, e.section);
                });
                if (sectionConflict) {
                    entry.is_conflicting = true;
                    reasons.add(`Bentrok kelompok mahasiswa ${entry.section} dengan ${sectionConflict.course_name} seksi ${sectionConflict.section}`);
                }
            }
        }
        
        entry.conflict_reasons = Array.from(reasons);
        if (entry.is_conflicting) conflictCount++;
    });
    
    // Update stats
    const conflictsEl = document.getElementById('sConflicts');
    if (conflictsEl) conflictsEl.textContent = conflictCount;
}
