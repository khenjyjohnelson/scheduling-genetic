# Omnitags — CodeIgniter 3 Project Overview

## What This Is

**Omnitags** is a multi-purpose CodeIgniter 3 (CI3) web application built on a **soft-coded, alias-driven architecture**. Every database table name, column name, and UI label is defined in a single JSON file (`assets/json/app.postman_environment.json`). The entire MVC layer reads from that file at runtime, meaning you can rename a table or field in one place and the whole app follows.

The project currently hosts a **university scheduling system** (tables E8–E13) embedded within a broader CRUD framework (tables A, B, C, D, E, F series).

## Documentation Index

| File | Contents |
|---|---|
| `00_overview.md` | ← This file. Project purpose, folder map, technology stack |
| `01_alias_system.md` | The JSON alias system — the single most important concept |
| `02_mvc_flow.md` | How Controller → Model → View works end-to-end |
| `03_routing.md` | How CI3 routes are auto-generated and common 404 causes |
| `04_view_patterns.md` | Standard view structure, helper functions, dual card/table pattern |
| `05_scheduling_domain.md` | E8–E13 scheduling tables, SchedulingController, drag-and-drop |
| `06_adding_new_table.md` | Step-by-step checklist for adding a new table to the system |
| `07_gotchas.md` | Known bugs, alias pitfalls, and things that will break silently |

## Technology Stack

| Layer | Technology |
|---|---|
| Backend | PHP 7.4+, CodeIgniter 3 |
| Database | MySQL / MariaDB via XAMPP |
| Frontend | Bootstrap 4, DataTables, jQuery, FontAwesome 5 |
| Auth | CI3 Session (role-based: values 1–5) |
| Config | `assets/json/app.postman_environment.json` (the alias file) |

## Project Root Structure (relevant parts only)

```
codeigniter3-omnitags/
├── application/
│   ├── config/
│   │   └── routes.php          ← Auto-generated from JSON alias file
│   ├── controllers/
│   │   ├── OmnitagsController.php   ← Base class ALL controllers extend
│   │   ├── Tabel_e12Controller.php  ← Course Offerings CRUD
│   │   ├── Tabel_e13Controller.php  ← Scheduled Classes CRUD
│   │   └── SchedulingController.php ← Optimization engine + admin hub
│   ├── models/
│   │   └── Tabel_e13.php       ← Standard model pattern
│   ├── helpers/                ← UI component functions (button, modal, input, card…)
│   └── views/
│       ├── layouts/            ← template.php (public), template_admin.php (admin)
│       ├── partials/           ← head.php, script.php, pre-script.php, nav…
│       └── contents/
│           ├── tabel_e12/      ← admin.php, index.php, laporan.php, history.php…
│           ├── tabel_e13/      ← admin.php, index.php, laporan.php…
│           └── scheduling/     ← admin.php (dashboard hub), index.php
├── assets/
│   ├── json/
│   │   └── app.postman_environment.json   ← THE alias config file
│   ├── datatables/             ← DataTables Bootstrap4 theme
│   ├── bootstrap/              ← Bootstrap 4
│   └── css/style.css           ← Custom styles
└── inspirations/               ← Reference projects (read-only source of ideas)
    ├── laravel11-scheduling/   ← Compiled blade views with drag-and-drop timetable
    └── scheduleMaker/          ← GitHub repos for UI inspiration
```

## The Golden Rule

> **Never hard-code a table name, column name, or UI label in PHP or view files.**
> Always read them from `$this->aliases['tabel_xxx']` or the equivalent view variable.
> The one exception: raw physical columns used for non-alias logic (e.g., `is_locked`, `deleted_at`)
> must be accessed directly via `$this->db->where()`, NOT through `get_xxx_by_field()`.
