/* ============================================
   Genetic Algorithm - App Logic
   ============================================ */

// Chart.js global config
Chart.defaults.color = '#9898b8';
Chart.defaults.borderColor = 'rgba(129, 140, 248, 0.08)';
Chart.defaults.font.family = "'Inter', sans-serif";

let fitnessChart = null;
let functionChart = null;
let populationChart = null;

// ============================================
// SLIDER BINDINGS
// ============================================
const sliders = [
    { id: 'populationSize', valId: 'populationSizeVal', format: v => v },
    { id: 'chromosomeLength', valId: 'chromosomeLengthVal', format: v => v },
    { id: 'generations', valId: 'generationsVal', format: v => v },
    { id: 'crossoverRate', valId: 'crossoverRateVal', format: v => (v / 100).toFixed(2) },
    { id: 'mutationRate', valId: 'mutationRateVal', format: v => (v / 100).toFixed(2) },
    { id: 'elitismCount', valId: 'elitismCountVal', format: v => v },
];

sliders.forEach(({ id, valId, format }) => {
    const slider = document.getElementById(id);
    const display = document.getElementById(valId);
    slider.addEventListener('input', () => {
        display.textContent = format(slider.value);
    });
});

// ============================================
// RESET DEFAULTS
// ============================================
function resetDefaults() {
    const defaults = {
        populationSize: 6,
        chromosomeLength: 4,
        generations: 20,
        crossoverRate: 70,
        mutationRate: 10,
        elitismCount: 2,
    };
    Object.entries(defaults).forEach(([key, val]) => {
        const el = document.getElementById(key);
        el.value = val;
        el.dispatchEvent(new Event('input'));
    });
    document.getElementById('selectionMethod').value = 'tournament';
}

// ============================================
// RUN GA
// ============================================
async function runGA() {
    const btn = document.getElementById('runBtn');
    btn.classList.add('loading');

    const config = {
        population_size: parseInt(document.getElementById('populationSize').value),
        chromosome_length: parseInt(document.getElementById('chromosomeLength').value),
        generations: parseInt(document.getElementById('generations').value),
        crossover_rate: parseInt(document.getElementById('crossoverRate').value) / 100,
        mutation_rate: parseInt(document.getElementById('mutationRate').value) / 100,
        selection_method: document.getElementById('selectionMethod').value,
        elitism_count: parseInt(document.getElementById('elitismCount').value),
    };

    try {
        const res = await fetch('/api/run-ga', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify(config),
        });
        const data = await res.json();
        renderResults(data);
    } catch (err) {
        console.error('GA failed:', err);
        alert('Gagal menjalankan GA. Periksa server Flask.');
    } finally {
        btn.classList.remove('loading');
    }
}

// ============================================
// RENDER RESULTS
// ============================================
function renderResults(data) {
    document.getElementById('emptyState').style.display = 'none';
    document.getElementById('resultsSection').style.display = 'block';

    const best = data.best_solution;
    const history = data.history;
    const config = data.config;

    // Stats
    document.getElementById('bestFitnessVal').textContent = best.fitness;
    document.getElementById('bestXVal').textContent = best.x;
    document.getElementById('bestChromoVal').textContent = best.chromosome;

    // Converged generation
    const optimalGen = history.findIndex(h => h.best_fitness === config.optimal_fitness);
    document.getElementById('convergedAtVal').textContent =
        optimalGen >= 0 ? `Gen ${history[optimalGen].generation}` : 'Belum Tercapai';

    // Color the best fitness stat
    const bestCard = document.getElementById('statBestFitness');
    if (best.fitness >= config.optimal_fitness) {
        bestCard.style.borderColor = 'rgba(129, 140, 248, 0.5)';
    } else {
        bestCard.style.borderColor = '';
    }

    renderFitnessChart(history);
    renderFunctionChart(config, best);
    renderPopulationChart(history, config);
    renderTable(history);
}

// ============================================
// FITNESS CHART
// ============================================
function renderFitnessChart(history) {
    const ctx = document.getElementById('fitnessChart').getContext('2d');
    if (fitnessChart) fitnessChart.destroy();

    const labels = history.map(h => h.generation);

    fitnessChart = new Chart(ctx, {
        type: 'line',
        data: {
            labels,
            datasets: [
                {
                    label: 'Kebugaran Terbaik',
                    data: history.map(h => h.best_fitness),
                    borderColor: '#818cf8',
                    backgroundColor: 'rgba(129, 140, 248, 0.1)',
                    borderWidth: 2.5,
                    fill: true,
                    tension: 0.3,
                    pointRadius: 3,
                    pointBackgroundColor: '#818cf8',
                    pointHoverRadius: 6,
                },
                {
                    label: 'Kebugaran Rata-rata',
                    data: history.map(h => h.avg_fitness),
                    borderColor: '#c084fc',
                    backgroundColor: 'rgba(192, 132, 252, 0.05)',
                    borderWidth: 2,
                    fill: true,
                    tension: 0.3,
                    pointRadius: 2,
                    pointBackgroundColor: '#c084fc',
                    pointHoverRadius: 5,
                    borderDash: [5, 3],
                },
                {
                    label: 'Kebugaran Terburuk',
                    data: history.map(h => h.worst_fitness),
                    borderColor: '#f472b6',
                    backgroundColor: 'rgba(244, 114, 182, 0.03)',
                    borderWidth: 1.5,
                    fill: false,
                    tension: 0.3,
                    pointRadius: 2,
                    pointBackgroundColor: '#f472b6',
                    pointHoverRadius: 4,
                    borderDash: [2, 4],
                },
            ],
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            interaction: {
                mode: 'index',
                intersect: false,
            },
            plugins: {
                legend: {
                    position: 'top',
                    labels: {
                        usePointStyle: true,
                        pointStyle: 'circle',
                        padding: 20,
                        font: { size: 12 },
                    },
                },
                tooltip: {
                    backgroundColor: 'rgba(15, 15, 46, 0.95)',
                    borderColor: 'rgba(129, 140, 248, 0.3)',
                    borderWidth: 1,
                    titleFont: { weight: 600 },
                    bodyFont: { size: 13 },
                    padding: 12,
                    cornerRadius: 8,
                },
            },
            scales: {
                x: {
                    title: { display: true, text: 'Generasi', font: { size: 12, weight: 500 } },
                    grid: { display: false },
                },
                y: {
                    title: { display: true, text: 'Kebugaran', font: { size: 12, weight: 500 } },
                    grid: { color: 'rgba(129, 140, 248, 0.06)' },
                },
            },
        },
    });
}

// ============================================
// FUNCTION PLOT
// ============================================
function renderFunctionChart(config, bestSolution) {
    const ctx = document.getElementById('functionChart').getContext('2d');
    if (functionChart) functionChart.destroy();

    const maxX = Math.pow(2, config.chromosome_length) - 1;
    const xVals = [];
    const yVals = [];
    for (let x = 0; x <= maxX; x += 0.5) {
        xVals.push(x);
        yVals.push(-(x * x) + 14 * x - 13);
    }

    functionChart = new Chart(ctx, {
        type: 'line',
        data: {
            labels: xVals,
            datasets: [
                {
                    label: 'f(x)',
                    data: yVals,
                    borderColor: 'rgba(129, 140, 248, 0.6)',
                    backgroundColor: 'rgba(129, 140, 248, 0.05)',
                    borderWidth: 2,
                    fill: true,
                    tension: 0.4,
                    pointRadius: 0,
                },
                {
                    label: `Terbaik: x=${bestSolution.x}`,
                    data: xVals.map(x => Math.abs(x - bestSolution.x) < 0.3 ? bestSolution.fitness : null),
                    borderColor: '#f472b6',
                    backgroundColor: '#f472b6',
                    borderWidth: 0,
                    pointRadius: xVals.map(x => Math.abs(x - bestSolution.x) < 0.3 ? 8 : 0),
                    pointBackgroundColor: '#f472b6',
                    pointBorderColor: 'rgba(244, 114, 182, 0.3)',
                    pointBorderWidth: 4,
                    showLine: false,
                },
                {
                    label: 'Optimal: x=7',
                    data: xVals.map(x => Math.abs(x - 7) < 0.3 ? 36 : null),
                    borderColor: '#22d3ee',
                    backgroundColor: '#22d3ee',
                    borderWidth: 0,
                    pointRadius: xVals.map(x => Math.abs(x - 7) < 0.3 ? 6 : 0),
                    pointBackgroundColor: 'rgba(34, 211, 238, 0.5)',
                    pointBorderColor: '#22d3ee',
                    pointBorderWidth: 2,
                    pointStyle: 'crossRot',
                    showLine: false,
                },
            ],
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            plugins: {
                legend: {
                    position: 'top',
                    labels: { usePointStyle: true, padding: 16, font: { size: 11 } },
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
                    title: { display: true, text: 'x', font: { size: 12, weight: 500 } },
                    grid: { display: false },
                    ticks: {
                        callback: function(value, index) {
                            const v = this.getLabelForValue(value);
                            return Number.isInteger(Number(v)) ? v : '';
                        },
                        maxTicksLimit: 20,
                    },
                },
                y: {
                    title: { display: true, text: 'f(x)', font: { size: 12, weight: 500 } },
                    grid: { color: 'rgba(129, 140, 248, 0.06)' },
                },
            },
        },
    });
}

// ============================================
// POPULATION DISTRIBUTION
// ============================================
function renderPopulationChart(history, config) {
    const ctx = document.getElementById('populationChart').getContext('2d');
    if (populationChart) populationChart.destroy();

    const lastGen = history[history.length - 1];
    const maxX = Math.pow(2, config.chromosome_length) - 1;

    // Count how many individuals at each x value
    const counts = {};
    lastGen.population.forEach(ind => {
        counts[ind.x] = (counts[ind.x] || 0) + 1;
    });

    const xLabels = [];
    const countData = [];
    for (let x = 0; x <= maxX; x++) {
        xLabels.push(x);
        countData.push(counts[x] || 0);
    }

    // Create gradient colors for bars
    const barColors = xLabels.map(x => {
        if (x === 7) return 'rgba(129, 140, 248, 0.8)';
        const dist = Math.abs(x - 7) / maxX;
        return `rgba(244, 114, 182, ${0.3 + (1 - dist) * 0.5})`;
    });

    populationChart = new Chart(ctx, {
        type: 'bar',
        data: {
            labels: xLabels,
            datasets: [{
                label: 'Individu',
                data: countData,
                backgroundColor: barColors,
                borderColor: barColors.map(c => c.replace(/[\d.]+\)$/, '1)')),
                borderWidth: 1,
                borderRadius: 6,
                borderSkipped: false,
            }],
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            plugins: {
                legend: { display: false },
                tooltip: {
                    backgroundColor: 'rgba(15, 15, 46, 0.95)',
                    borderColor: 'rgba(129, 140, 248, 0.3)',
                    borderWidth: 1,
                    cornerRadius: 8,
                    callbacks: {
                        title: (items) => `x = ${items[0].label}`,
                        label: (item) => `${item.raw} individu`,
                    },
                },
            },
            scales: {
                x: {
                    title: { display: true, text: 'Nilai x', font: { size: 12, weight: 500 } },
                    grid: { display: false },
                },
                y: {
                    title: { display: true, text: 'Jumlah', font: { size: 12, weight: 500 } },
                    grid: { color: 'rgba(129, 140, 248, 0.06)' },
                    ticks: { stepSize: 1 },
                },
            },
        },
    });
}

// ============================================
// HISTORY TABLE
// ============================================
function renderTable(history) {
    const tbody = document.getElementById('historyBody');
    tbody.innerHTML = '';

    history.forEach(gen => {
        const tr = document.createElement('tr');

        const fitClass = gen.best_fitness >= 36 ? 'optimal'
            : gen.best_fitness >= 20 ? 'good' : 'low';

        tr.innerHTML = `
            <td>${gen.generation}</td>
            <td><span class="chromo-bits">${gen.best_chromosome}</span></td>
            <td>${gen.best_x}</td>
            <td><span class="fitness-badge ${fitClass}">${gen.best_fitness}</span></td>
            <td>${gen.avg_fitness}</td>
            <td>${gen.worst_fitness}</td>
        `;
        tbody.appendChild(tr);
    });
}
