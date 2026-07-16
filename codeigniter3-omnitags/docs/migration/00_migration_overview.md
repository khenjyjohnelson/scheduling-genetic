# Migration Overview — Moving Omnitags to a Modern Framework

## Why Migrate?

| Pain Point | Current (CI3 + PHP 7.4) | Modern Alternative |
|---|---|---|
| PHP 7.4 EOL | No security patches since Nov 2022 | PHP 8.2+ required |
| No typed properties | Silent null bugs everywhere | PHP 8 enums, typed props |
| JSON alias file is a global god-object | Any typo breaks the whole app silently | ORM with typed models |
| CI3 has no active maintenance | Accumulating CVEs | CI4, Laravel 11, Symfony 7 all LTS |
| jQuery + DataTables UX | Feels dated; no reactive state | React, Vue, Livewire |
| No queue/job system | Optimization blocks the HTTP thread | Laravel Jobs, Bull MQ |

## Target Framework Decision Tree

```
Do you want to keep PHP?
├─ Yes
│   ├─ Want minimal rewrite? → CodeIgniter 4      (doc: 01_to_ci4.md)
│   └─ Want full modern features? → Laravel 11    (doc: 02_to_laravel.md)
└─ No
    ├─ Want pure JavaScript (API + frontend)?
    │   ├─ Small team, full-stack JS → Next.js    (doc: 03_to_nextjs.md)
    │   └─ Vue preferred → Nuxt 3                 (same patterns as Next.js)
    └─ Want an ERP / integrated platform? → Odoo  (doc: 04_to_odoo.md)
```

## What All Migrations Share

### 1. The Alias System → Typed Models

The JSON alias file is the heart of Omnitags. Its core concept (one source of truth
for names) maps to **typed model classes** in every modern framework:

```
JSON key "tabel_e13_field5" = "day_of_week"
→ a typed property: public int $day_of_week
```

The migration does not lose this concept — it makes it **compile-time safe** instead
of runtime-dynamic.

### 2. Role-Based Access

`session_all/session_3/page_session_3` → Middleware / Gate / Policy in every framework.

### 3. Soft Deletes

`deleted_at` column → supported natively in Laravel (SoftDeletes trait),
CI4 (manual, same as CI3), Odoo (active field), or via Prisma/Sequelize middleware.

### 4. The Scheduling Engine

`SchedulingController::optimize()` is pure PHP greedy logic — no framework-specific
code. It can be extracted to a standalone class and dropped into any framework with
zero changes to the algorithm itself. Only the DB access layer changes.

## Common Migration Assets

### Database Export

```bash
# From XAMPP
mysqldump -u root omnitags_db > omnitags_dump.sql
```

The dump gives you the real schema. Use it to generate typed models in the target framework.

### Real Column → Alias Mapping Reference

See `docs/01_alias_system.md` for the full E8–E13 column mapping.
For any other table, run:

```bash
python3 -c "
import json
data = json.load(open('assets/json/app.postman_environment.json'))['values']
for d in data:
    print(f\"{d['key']:40} = {d['value']}\")
"
```

## File Index

| File | Migration target |
|---|---|
| `01_to_ci4.md` | CodeIgniter 4 — lowest friction, same PHP ecosystem |
| `02_to_laravel.md` | Laravel 11 — recommended for long-term maintainability |
| `03_to_nextjs.md` | Next.js 14 — full JavaScript stack |
| `04_to_odoo.md` | Odoo 17 — ERP platform approach |
