<?php
defined('BASEPATH') or exit('No direct script access allowed');

include 'OmnitagsController.php';

/**
 * SchedulingController
 *
 * Handles the course-scheduling workflow:
 *   E8  = Semesters
 *   E9  = Lecturers
 *   E10 = Rooms
 *   E11 = Courses  (has: sks, requires_lab)
 *   E12 = Course Offerings  (has: id_semester, id_course, id_lecturer, enrolled_students)
 *   E13 = Scheduled Classes (has: id_semester, id_course_offering, id_room,
 *                                  id_lecturer, day_of_week, start_allocation, is_locked)
 *
 * The optimize() method runs a Genetic Algorithm (GA) to assign every
 * non-locked E12 offering to a conflict-free room + time allocation, then
 * writes the result into E13.
 */
class SchedulingController extends OmnitagsController
{
    // ── Scheduling Constants ───────────────────────────────────────────
    private const DAYS         = 5;    // Monday–Friday
    private const ALLOCATIONS  = 8;    // time allocations 0–7 per day
    // ──────────────────────────────────────────────────────────────────

    public function __construct()
    {
        parent::__construct();
        $this->load->model([
            'Tabel_e8', 'Tabel_e9', 'Tabel_e10',
            'Tabel_e11', 'Tabel_e12', 'Tabel_e13',
        ]);
    }

    // ── Public pages ───────────────────────────────────────────────────

    public function index()
    {
        $this->declarew();
        $this->session_all();

        $data1 = [
            'title'     => 'Dashboard Penjadwalan',
            'semesters' => $this->tl_e8->get_all_e8()->result(),
            'lecturers' => $this->tl_e9->get_all_e9()->result(),
            'rooms'     => $this->tl_e10->get_all_e10()->result(),
            'courses'   => $this->tl_e11->get_all_e11()->result(),
        ];

        $this->load_page('tabel_e8', 'contents/scheduling/index', $data1);
    }

    public function admin()
    {
        $this->declarew();
        $this->page_session_3();

        $data1 = [
            'title'  => 'Admin Penjadwalan',
            'konten' => 'contents/scheduling/admin',
            'dekor'  => $this->tl_b1->dekor($this->theme_id, $this->aliases['tabel_e8']),
            'semesters' => $this->tl_e8->get_all_e8()->result(),
            'lecturers' => $this->tl_e9->get_all_e9()->result(),
            'rooms'     => $this->tl_e10->get_all_e10()->result(),
            'courses'   => $this->tl_e11->get_all_e11()->result(),
        ];

        $this->load_page('tabel_e8', 'layouts/template_admin', $data1);
    }

    // ── Genetic Algorithm Optimizer ────────────────────────────────────

    /**
     * optimize($semester_id)
     *
     * Entry point called by the "Optimasi Jadwal" button on E12 admin.
     * Runs the GA, deletes every non-locked E13 row for this semester,
     * then inserts the winners. Redirects to E13 admin when done.
     *
     * GA overview
     * ───────────
     * Chromosome  : array of N genes, one per offering.
     *               gene[i] = ['room_id' => int, 'day' => 1-5, 'allocation' => 0-7]
     * Fitness     : starts at 0; each conflicting allocation-unit subtracts CONFLICT_PEN.
     *               Perfect schedule = 0; conflicts make it negative.
     * Selection   : tournament (k=3)
     * Crossover   : single-point
     * Mutation    : per-gene, probability MUTATION_R; re-randomises room/day/allocation
     * Elitism     : top ELITISM chromosomes survive unchanged each generation
     */
    public function optimize($semester_id)
    {
        set_time_limit(120);
        ini_set('memory_limit', '256M');

        $this->declarew();
        $this->session_3();

        // ── 1. Validate semester ──────────────────────────────────────
        $semester = $this->tl_e8->get_e8_by_field('tabel_e8_field1', $semester_id)->row();
        if (!$semester) {
            redirect(site_url('invalid'));
        }

        // ── 2. Load locked entries (must survive re-optimisation) ─────
        //    Join E12 + E11 to get the SKS (duration) for each locked allocation.
        $this->db->select('e13.*, e11.sks as sks');
        $this->db->from($this->aliases['tabel_e13'] . ' as e13');
        $this->db->join($this->aliases['tabel_e12'] . ' as e12', 'e13.id_course_offering = e12.id', 'left');
        $this->db->join($this->aliases['tabel_e11'] . ' as e11', 'e12.id_course = e11.id',          'left');
        $this->db->where('e13.id_semester', $semester_id);
        $this->db->where('e13.is_locked', 1);
        $locked_rows = $this->db->get()->result();

        // Build locked-allocation lookup tables used by the fitness function.
        $locked_allocations = ['lecturer' => [], 'room' => []];
        foreach ($locked_rows as $l) {
            $duration = max(1, (int)($l->sks ?? 1));
            for ($s = 0; $s < $duration; $s++) {
                $key = $l->day_of_week * 100 + ($l->start_allocation + $s);
                $locked_allocations['lecturer'][$l->id_lecturer][$key] = true;
                $locked_allocations['room'][$l->id_room][$key]         = true;
            }
        }

        // ── 3. Load offerings (E12 ⋈ E11) ─────────────────────────────
        $this->db->select('e12.*, e11.sks, e11.requires_lab');
        $this->db->from($this->aliases['tabel_e12'] . ' as e12');
        $this->db->join($this->aliases['tabel_e11'] . ' as e11', 'e12.id_course = e11.id');
        $this->db->where('e12.id_semester', $semester_id);
        $offerings = array_values($this->db->get()->result());

        if (empty($offerings)) {
            set_flashdata($this->views['flash1'], 'Tidak ada offering untuk semester ini.');
            set_flashdata('toast', $this->views['flash1_func1']);
            redirect(site_url($this->aliases['tabel_e13'] . '/admin'));
        }

        // Skip offerings that are already fully locked.
        $locked_offering_ids = array_map(function($l) { return $l->id_course_offering; }, $locked_rows);
        $offerings = array_values(array_filter(
            $offerings,
            function($o) use ($locked_offering_ids) { return !in_array($o->id, $locked_offering_ids); }
        ));

        if (empty($offerings)) {
            set_flashdata($this->views['flash1'], 'Semua offering sudah terkunci. Tidak ada yang perlu dioptimasi.');
            set_flashdata('toast', $this->views['flash1_func1']);
            redirect(site_url($this->aliases['tabel_e13'] . '/admin'));
        }

        // ── 4. Pre-filter valid rooms per offering ────────────────────
        //    Index: offering.id => [room_id, room_id, ...]
        $all_rooms  = $this->tl_e10->get_all_e10()->result();
        $valid_rooms = [];
        foreach ($offerings as $off) {
            $suitable = [];
            foreach ($all_rooms as $room) {
                if ((int)$room->capacity < (int)$off->enrolled_students) continue;
                if ($off->requires_lab && strtolower($room->type) !== 'lab')  continue;
                $suitable[] = $room->id;
            }
            $valid_rooms[$off->id] = $suitable;
        }

        // ── 5. Genetic Algorithm ──────────────────────────────────────
        //
        // GA Parameters (adapted from fastAPI-backend/app/ga.py)
        //
        $GA_POPULATION   = 100;   // chromosomes per generation
        $GA_GENERATIONS  = 150;   // max iterations
        $GA_ELITISM      = 10;    // top N survive unchanged
        $GA_MUTATION_RATE = 0.2;  // base mutation probability per gene
        $GA_TOURNAMENT_K  = 5;    // tournament selection pool size

        $n = count($offerings);   // number of genes per chromosome

        // ── Helper: Build a single random chromosome ─────────────────
        //    chromosome[i] = ['room_id'=>int, 'day'=>1-5, 'allocation'=>0-7]
        $randomChromosome = function () use ($offerings, $valid_rooms, $n) {
            $genes = [];
            for ($i = 0; $i < $n; $i++) {
                $off      = $offerings[$i];
                $duration = max(1, (int)$off->sks);
                $maxAlloc = max(0, self::ALLOCATIONS - $duration);
                $rooms    = $valid_rooms[$off->id] ?? [];

                if (!empty($rooms)) {
                    $genes[$i] = [
                        'room_id'    => $rooms[array_rand($rooms)],
                        'day'        => mt_rand(1, self::DAYS),
                        'allocation' => mt_rand(0, $maxAlloc),
                    ];
                } else {
                    // No valid room — mark as unplaceable
                    $genes[$i] = [
                        'room_id'    => 0,
                        'day'        => 1,
                        'allocation' => 0,
                    ];
                }
            }
            return $genes;
        };

        // ── Helper: Calculate fitness (penalty-based) ────────────────
        //    Perfect schedule = 1000. Each collision subtracts points.
        $calcFitness = function (array $chromosome) use (
            $offerings, $n, $locked_allocations
        ) {
            $score = 1000.0;
            $room_usage     = [];
            $lecturer_usage = [];

            // First, seed with locked allocations so any collision with
            // a locked entry is immediately penalised.
            foreach ($locked_allocations['room'] as $rid => $slots) {
                foreach ($slots as $key => $v) {
                    $room_usage[$rid . '_' . $key] = true;
                }
            }
            foreach ($locked_allocations['lecturer'] as $lid => $slots) {
                foreach ($slots as $key => $v) {
                    $lecturer_usage[$lid . '_' . $key] = true;
                }
            }

            for ($i = 0; $i < $n; $i++) {
                $gene     = $chromosome[$i];
                $off      = $offerings[$i];
                $rid      = $gene['room_id'];
                $day      = $gene['day'];
                $alloc    = $gene['allocation'];
                $duration = max(1, (int)$off->sks);
                $lid      = $off->id_lecturer;

                // Heavy penalty for unplaceable offering
                if ($rid === 0) {
                    $score -= 50;
                    continue;
                }

                for ($s = 0; $s < $duration; $s++) {
                    $key = $day * 100 + ($alloc + $s);

                    // Room collision
                    $rKey = $rid . '_' . $key;
                    if (isset($room_usage[$rKey])) {
                        $score -= 15;
                    }
                    $room_usage[$rKey] = true;

                    // Lecturer collision
                    $lKey = $lid . '_' . $key;
                    if (isset($lecturer_usage[$lKey])) {
                        $score -= 15;
                    }
                    $lecturer_usage[$lKey] = true;
                }
            }

            return max(0.0, $score);
        };

        // ── Helper: Tournament selection (returns INDEX) ─────────────
        $tournamentSelect = function (array &$population, array &$fitnesses)
            use ($GA_TOURNAMENT_K)
        {
            $popSize = count($population);
            $bestIdx = mt_rand(0, $popSize - 1);
            for ($t = 1; $t < $GA_TOURNAMENT_K; $t++) {
                $rival = mt_rand(0, $popSize - 1);
                if ($fitnesses[$rival] > $fitnesses[$bestIdx]) {
                    $bestIdx = $rival;
                }
            }
            return $bestIdx;
        };

        // ── Helper: Uniform crossover ────────────────────────────────
        $crossover = function (array $p1, array $p2) use ($n) {
            $child = [];
            for ($i = 0; $i < $n; $i++) {
                $child[$i] = (mt_rand(0, 1) === 0) ? $p1[$i] : $p2[$i];
            }
            return $child;
        };

        // ── Helper: Adaptive mutation ────────────────────────────────
        $mutate = function (array &$chromosome, float $parentFitness) use (
            $offerings, $valid_rooms, $n, $GA_MUTATION_RATE
        ) {
            // Reduce mutation rate for high-fitness chromosomes
            $rate = $GA_MUTATION_RATE;
            if ($parentFitness > 950) {
                $rate *= 0.1;
            } elseif ($parentFitness > 800) {
                $rate *= 0.5;
            }

            for ($i = 0; $i < $n; $i++) {
                if ((mt_rand(0, 10000) / 10000.0) < $rate) {
                    $off      = $offerings[$i];
                    $duration = max(1, (int)$off->sks);
                    $maxAlloc = max(0, self::ALLOCATIONS - $duration);
                    $rooms    = $valid_rooms[$off->id] ?? [];

                    if (!empty($rooms)) {
                        $chromosome[$i] = [
                            'room_id'    => $rooms[array_rand($rooms)],
                            'day'        => mt_rand(1, self::DAYS),
                            'allocation' => mt_rand(0, $maxAlloc),
                        ];
                    }
                }
            }
        };

        // ── 5a. Initialise population ────────────────────────────────
        $population = [];
        $fitnesses  = [];
        for ($p = 0; $p < $GA_POPULATION; $p++) {
            $population[$p] = $randomChromosome();
            $fitnesses[$p]  = $calcFitness($population[$p]);
        }

        $bestFitness    = -1;
        $bestChromosome = $population[0];

        // ── 5b. Evolve ──────────────────────────────────────────────
        for ($gen = 0; $gen < $GA_GENERATIONS; $gen++) {

            // Track best
            for ($p = 0; $p < count($population); $p++) {
                if ($fitnesses[$p] > $bestFitness) {
                    $bestFitness    = $fitnesses[$p];
                    $bestChromosome = $population[$p];
                }
            }

            // Early stopping: perfect schedule (no conflicts)
            if ($bestFitness >= 1000) {
                break;
            }

            // Sort by fitness descending (for elitism)
            array_multisort($fitnesses, SORT_DESC, $population);

            // Build next generation
            $nextPop = [];
            $nextFit = [];

            // Elitism: carry top chromosomes unchanged
            for ($e = 0; $e < $GA_ELITISM && $e < count($population); $e++) {
                $nextPop[] = $population[$e];
                $nextFit[] = $fitnesses[$e];
            }

            // Fill remaining slots with offspring
            while (count($nextPop) < $GA_POPULATION) {
                $idx1 = $tournamentSelect($population, $fitnesses);
                $idx2 = $tournamentSelect($population, $fitnesses);

                $child = $crossover($population[$idx1], $population[$idx2]);

                // Use already-stored fitness (no recalculation needed)
                $parentMaxFit = max($fitnesses[$idx1], $fitnesses[$idx2]);
                $mutate($child, $parentMaxFit);

                $childFit = $calcFitness($child);
                $nextPop[] = $child;
                $nextFit[] = $childFit;
            }

            $population = $nextPop;
            $fitnesses  = $nextFit;
        }

        // Final best check after last generation
        for ($p = 0; $p < count($population); $p++) {
            if ($fitnesses[$p] > $bestFitness) {
                $bestFitness    = $fitnesses[$p];
                $bestChromosome = $population[$p];
            }
        }

        $best_chrom = $bestChromosome;

        // ── 6. Write best chromosome to E13 ──────────────────────────

        // Clear non-locked rows for this semester
        $this->db->where('id_semester', $semester_id);
        $this->db->where('is_locked', 0);
        $this->db->delete($this->aliases['tabel_e13']);

        // Re-seed collision maps with locked allocations so the insert pass
        // does a final hard-conflict check before writing each row.
        $final_lecturer = $locked_allocations['lecturer'];
        $final_room     = $locked_allocations['room'];

        $assigned = 0;
        $failed   = 0;

        foreach ($best_chrom as $i => $gene) {
            $off      = $offerings[$i];
            $rid      = $gene['room_id'];
            $day      = $gene['day'];
            $allocation     = $gene['allocation'];
            $duration = max(1, (int)$off->sks);
            $lid      = $off->id_lecturer;

            // Offering has no suitable room at all
            if ($rid === 0) { $failed++; continue; }

            // Hard conflict check (catches residual conflicts from best chrom)
            $conflict = false;
            for ($s = 0; $s < $duration && !$conflict; $s++) {
                $key = $day * 100 + ($allocation + $s);
                if (isset($final_lecturer[$lid][$key]) || isset($final_room[$rid][$key])) {
                    $conflict = true;
                }
            }
            if ($conflict) { $failed++; continue; }

            // Generate the custom string ID (e.g. 04001, 04002, ...)
            $code = $this->add_code('tabel_e13', 'id', 5, '04');

            // Insert
            $this->tl_e13->insert_e13([
                'id'                 => $code,
                'id_semester'        => $semester_id,
                'id_course_offering' => $off->id,
                'id_room'            => $rid,
                'id_lecturer'        => $lid,
                'day_of_week'        => $day,
                'start_allocation'   => $allocation,
                'is_locked'          => 0,
                'created_at'         => date('Y-m-d H:i:s'),
                'updated_at'         => date('Y-m-d H:i:s'),
                'updated_by'         => userdata('id'),
            ]);

            // Mark as occupied for subsequent inserts
            for ($s = 0; $s < $duration; $s++) {
                $key = $day * 100 + ($allocation + $s);
                $final_lecturer[$lid][$key] = true;
                $final_room[$rid][$key]     = true;
            }

            $assigned++;
        }

        $fitnessDisplay = round($bestFitness, 1);
        set_flashdata(
            $this->views['flash1'],
            "Optimasi Jadwal (Genetic Algorithm) selesai. " .
            "Fitness: {$fitnessDisplay}/1000, " .
            "Berhasil: {$assigned}, Gagal/konflik: {$failed}."
        );
        set_flashdata('toast', $this->views['flash1_func1']);
        redirect(site_url($this->aliases['tabel_e13'] . '/admin'));
    }

}
