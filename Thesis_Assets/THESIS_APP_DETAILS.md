# Technical Implementation Guide for Thesis Chapters 4 & 5
**System Name:** Academic Scheduling System with Genetic Algorithm  
**Framework:** CodeIgniter 3 (PHP) & Omnitags Dynamic ORM  

*This document contains a comprehensive breakdown of the application's implementation. Provide this to your AI / Word Copilot so it can draft highly detailed and accurate versions of Chapter 4 (Implementation & Testing) and Chapter 5 (Conclusions & Suggestions).*

---

## 1. System Architecture & Database (Omnitags Framework)

The system departs from standard CodeIgniter 3 static models by utilizing a custom engine called **Omnitags**. This is a crucial architectural detail for Chapter 4.

### 1.1 Dynamic Schema Mapping
Instead of hardcoding database interactions, the system relies on a central JSON configuration file (`assets/json/app.postman_environment.json`). This file dictates how the UI renders tables and forms, and how the backend queries the database.
*   **Controller:** `OmnitagsController.php` dynamically parses the JSON and automatically handles CRUD (Create, Read, Update, Delete) for all master data.
*   **Flexibility:** This allows academic staff to easily modify table headers or field aliases without requiring a programmer to touch the PHP code.

### 1.2 Core Database Entities
The scheduling system relies on six interconnected tables:
1.  **`Tabel E8` (Semesters):** Tracks the active semester (e.g., Odd Semester 2025/2026).
2.  **`Tabel E9` (Lecturers / Dosen):** Contains lecturer details and their `max_allocations` (maximum time allocations they can teach per week).
3.  **`Tabel E10` (Rooms / Ruangan):** Stores physical room data. Key fields include `kapasitas` (maximum student capacity) and `tipe` (whether it is a standard 'teori' room or a 'lab').
4.  **`Tabel E11` (Courses / Mata Kuliah):** Stores curriculum data. Key fields include `sks` (credits, which directly translates to duration/time allocations) and `requires_lab` (boolean 0 or 1).
5.  **`Tabel E12` (Course Offerings / Kelas Dibuka):** The intersection of Courses and Lecturers for a specific semester. Includes `enrolled_students`.
6.  **`Tabel E13` (Scheduled Classes):** The final output table written by the Genetic Algorithm. Contains the finalized `id_room`, `day_of_week`, `start_allocation`, and the `is_locked` status.

---

## 2. User Interface (UI) Implementation Details

Chapter 4.2 should describe the implemented interfaces. Here are the specific pages built into the system:

### 2.1 Master Data Management
*   **Data Dosen, Ruangan, Mata Kuliah:** Built using the Omnitags dynamic table viewer (`application/views/contents/dynamic_table`). Users can Add, Edit, and Delete records.

### 2.2 Form P3 Import (ImportController.php)
*   **Excel Upload:** Instead of manual entry, academic staff can use the Import feature. `ImportController.php` parses uploaded `.xls` or `.xlsx` files using the `PhpOffice\PhpSpreadsheet` library to batch-create Course Offerings (Tabel E12).

### 2.3 The Scheduling Dashboard (`application/views/contents/scheduling/admin.php`)
*   **Execution Trigger:** A dedicated panel where the user selects the target Semester and clicks the "Optimasi Jadwal" (Optimize Schedule) button. This triggers the Genetic Algorithm via AJAX to `/scheduling/optimize`.

### 2.4 Expert Adjustment Grid (`application/views/contents/tabel_e13/admin.php`)
*   **Visual Timetable:** Schedules are rendered in an interactive HTML grid (Days horizontally, Time Allocations vertically).
*   **Drag-and-Drop:** Built using native HTML5 drag-and-drop APIs. Users can click a scheduled class card and drag it to a new time allocation or day. Dropping a card fires a POST request to `Tabel_e13Controller/move_allocation` to instantly update the database.
*   **Schedule Locking:** Each card has a "Lock" button. Clicking it sets `is_locked = 1` in the database. Locked classes turn a distinct color and are protected from future algorithmic changes.

---

## 3. Genetic Algorithm Implementation Details

This is the core of Chapter 4.3. The optimization logic is built natively in PHP inside `application/controllers/SchedulingController.php`.

### 3.1 GA Hyperparameters (Code vs. Thesis Design)
*Your Copilot should note these as "implementation adjustments" to improve processing speed.*
*   **Population Size (`POP_SIZE`):** 30 chromosomes (Adjusted from 50)
*   **Maximum Generations (`GENERATIONS`):** 150 generations (Adjusted from 100)
*   **Mutation Rate (`MUTATION_R`):** 0.12 or 12% (Adjusted from 0.1)
*   **Selection Method:** Tournament Selection (`k = 3`)
*   **Crossover Method:** Single-point crossover
*   **Elitism (`ELITISM`):** Top 5 chromosomes survive to the next generation without changes to prevent regression.

### 3.2 Chromosome & Gene Representation
*   A **Chromosome** is an array of $N$ genes, where $N$ is the number of unlocked Course Offerings.
*   A **Gene** is represented as a PHP associative array:
    ```php
    ['room_id' => int, 'day' => 1-5, 'allocation' => 0-7]
    ```

### 3.3 The Optimization Lifecycle (How `optimize()` works)
1.  **Load Data:** Fetches all valid rooms and all `E12` offerings for the semester.
2.  **Filter Locked Schedules:** Loads all `E13` schedules where `is_locked = 1` into a collision map. The GA will *never* move these.
3.  **Initial Population:** Calls `ga_random_chromosome()` 30 times. It assigns random rooms (filtering for capacity and lab requirements), random days (1-5), and random allocations (0-7).
4.  **Evolution Loop (1 to 150):**
    *   **Fitness Evaluation:** Calculates the score for each of the 30 chromosomes.
    *   **Sort:** Ranks chromosomes from best (highest/closest to 0) to worst.
    *   **Elitism:** Copies the top 5 schedules directly to the next generation array.
    *   **Crossover & Mutation:** Fills the remaining 25 slots by running Tournament Selection (picking the best of 3 random parents), crossing their genes (`ga_crossover`), and mutating genes at a 12% chance (`ga_mutate`).
5.  **Termination & Save:** Once generation 150 is reached (or a perfect 0 score is hit), the best chromosome is parsed. The system performs one final hard-conflict check, then runs an SQL `INSERT` to save the new schedule to `Tabel E13`.

### 3.4 Fitness Function & Constraints (`ga_fitness()`)
The fitness function uses a **Penalty System**. A perfect schedule has a score of `0`. 
The system deducts `200 points` (`CONFLICT_PEN = 200`) for every single allocation unit (SKS) that violates a constraint.

**Hard Constraints Enforced (Implemented):**
1.  **Lecturer Conflict:** A lecturer (`id_lecturer`) cannot be scheduled in two places at the exact same day and allocation.
2.  **Room Conflict:** A room (`id_room`) cannot host two classes at the exact same day and allocation.
3.  **Room Capacity:** Validated *before* placement. The chosen room's `kapasitas` must be $\ge$ the class's `enrolled_students`.
4.  **Laboratory Requirement:** Validated *before* placement. If a course `requires_lab = 1`, it can only be placed in rooms where `tipe = 'lab'`.

**Soft Constraints (Not Implemented):**
*   *Note for Limitations:* The code focuses purely on resolving clashes. It does not calculate soft constraints like lecturer preferred days, balancing room usage, or maximizing lab utilization beyond strict requirements. The GA is purely conflict-driven.

---

## 4. Testing Guidelines for Chapter 4.4 & 4.5

### 4.1 Black Box Testing Scenarios (Example Structure)
Your Copilot can generate a Black Box Testing table based on these implemented functions:
1.  **Test:** Import Form P3 (Excel). **Expected:** Data populates E12 table. **Status:** Valid.
2.  **Test:** Run "Optimasi Jadwal". **Expected:** GA executes and outputs a schedule to E13. **Status:** Valid.
3.  **Test:** Drag-and-Drop Schedule. **Expected:** UI card moves and DB updates via `/move_allocation`. **Status:** Valid.
4.  **Test:** Lock Schedule. **Expected:** Card color changes, `is_locked` becomes 1, and subsequent GA runs ignore the card. **Status:** Valid.

### 4.2 Algorithm Testing (Mock Data for your Copilot)
You will need to provide your Copilot with the actual numbers you got when running the system. For example, tell your Copilot:
> *"The algorithm was tested with 50 course offerings, 20 lecturers, and 10 rooms. It ran for 150 generations and completed in X seconds, resolving all hard conflicts (Fitness = 0)."*

---

## 5. Conclusions & Suggestions for Chapter 5

### 5.1 Conclusion Points (Based on implementation)
*   **Success of GA:** The Genetic Algorithm successfully prevents double-booking (lecturer/room collisions) and respects room capacity and lab requirements.
*   **Flexibility:** The "Expert Adjustment" interface (drag-and-drop and locking) proved critical. It allows academic staff to resolve edge cases or human-preference factors (soft constraints) that the algorithm does not handle.
*   **Framework Viability:** Building the algorithm natively in PHP (CodeIgniter) rather than a separate Python microservice simplified deployment and maintenance for the university.

### 5.2 Suggestions for Future Work
*   **Implement Soft Constraints:** Enhance the `ga_fitness()` PHP function to calculate and reward lecturer time preferences (e.g., lecturers who only want to teach mornings) or balance room utilization.
*   **SIAKAD Integration:** Develop RESTful APIs within the CodeIgniter framework to seamlessly pull Form P3 data from the main Academic Information System, bypassing the need for manual Excel imports.
*   **Algorithm Speed:** As datasets grow, PHP execution times may bottleneck. Future research could explore rewriting just the `optimize()` loop in a compiled language (like Go or Rust) or optimizing database write batches.
