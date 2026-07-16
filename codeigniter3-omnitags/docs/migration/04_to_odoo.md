# Migrating Omnitags → Odoo 17

## When to Choose Odoo

Choose Odoo when you want:
- A full **ERP platform** with HR, accounting, and inventory alongside scheduling
- Built-in multi-company, multi-user, and permission system
- The scheduling to be a **module** inside a broader university management system
- Python-based backend (modern, actively maintained)

> **Warning:** Odoo is a large platform. If you only need scheduling, Laravel or Next.js
> are simpler. Odoo shines when scheduling is *one module of many*.

## Architecture Overview

```
Odoo 17 (Python 3.10+, PostgreSQL)
├── Custom Module: omnitags_scheduling
│   ├── models/          ← Python classes replace CI3 PHP models
│   ├── views/           ← XML forms/lists replace PHP views
│   ├── wizards/         ← Optimizer dialog replaces modal+controller
│   ├── controllers/     ← JSON-RPC API controllers (optional)
│   └── security/        ← ACL files replace page_session_3()
└── Odoo core provides:
    Auth, RBAC, ORM, Reporting (QWeb), REST API, Scheduler (cron)
```

## Concept Mapping: CI3 → Odoo

| CI3 (Omnitags) | Odoo 17 Equivalent |
|---|---|
| `app.postman_environment.json` | Python model class `_name`, `_columns` |
| `$this->aliases['tabel_e13']` | `_name = 'omnitags.scheduled.class'` |
| `$this->aliases['tabel_e13_field5']` | field definition: `day_of_week = fields.Integer()` |
| `get_all_e13()` | `self.env['omnitags.scheduled.class'].search([])` |
| `get_e13_by_field('tabel_e13_field2', id)` | `self.search([('id_semester', '=', semester_id)])` |
| `insert_e13($data)` | `self.create({'id_semester': ..., ...})` |
| `update_e13($data, $id)` | `record.write({'day_of_week': ..., })` |
| `soft_delete (deleted_at)` | Odoo `active` field: `active = fields.Boolean(default=True)` |
| `page_session_3()` (admin only) | `ir.model.access.csv` ACL + security groups |
| Flash notifications | `raise UserError(...)` or `return {'type': 'ir.actions.client', ...}` |
| DataTables (list view) | Odoo built-in list view XML |
| Admin CRUD page | Odoo form + list view (XML) |
| Drag-and-drop grid | Odoo Calendar view or custom JS widget |
| `SchedulingController::optimize()` | Odoo Wizard (`TransientModel`) + Scheduled Action (cron) |

## Module Structure

```
addons/omnitags_scheduling/
├── __init__.py
├── __manifest__.py
├── models/
│   ├── __init__.py
│   ├── semester.py          # e8_semesters
│   ├── lecturer.py          # e9_lecturers
│   ├── room.py              # e10_rooms
│   ├── course.py            # e11_courses
│   ├── course_offering.py   # e12_course_offerings
│   └── scheduled_class.py   # e13_scheduled_classes
├── wizards/
│   └── optimize_wizard.py   # replaces SchedulingController::optimize()
├── views/
│   ├── semester_views.xml
│   ├── scheduled_class_views.xml
│   └── menus.xml
└── security/
    └── ir.model.access.csv
```

### `__manifest__.py`

```python
{
    'name': 'Omnitags Scheduling',
    'version': '17.0.1.0.0',
    'category': 'Education',
    'depends': ['base', 'mail'],
    'data': [
        'security/ir.model.access.csv',
        'views/semester_views.xml',
        'views/scheduled_class_views.xml',
        'views/menus.xml',
    ],
    'installable': True,
    'application': True,
}
```

## Models (Python)

### E13 — Scheduled Classes

```python
# models/scheduled_class.py
from odoo import models, fields, api
from odoo.exceptions import UserError

class ScheduledClass(models.Model):
    _name        = 'omnitags.scheduled.class'
    _description = 'Scheduled Classes'
    _order       = 'id desc'

    # Maps to e13_scheduled_classes columns
    id_semester        = fields.Many2one('omnitags.semester',        string='Semester',        required=True)
    id_course_offering = fields.Many2one('omnitags.course.offering', string='Course Offering', required=True)
    id_room            = fields.Many2one('omnitags.room',            string='Room',            required=True)

    day_of_week = fields.Selection([
        ('1', 'Senin'),
        ('2', 'Selasa'),
        ('3', 'Rabu'),
        ('4', 'Kamis'),
        ('5', 'Jumat'),
    ], string='Day', required=True)

    start_slot  = fields.Integer(string='Start Slot', required=True)
    is_locked   = fields.Boolean(string='Locked', default=False)

    # Odoo soft-delete equivalent
    active      = fields.Boolean(default=True)

    # Computed: duration from course SKS
    sks         = fields.Integer(related='id_course_offering.id_course.sks',
                                  string='SKS', store=True)

    def action_lock(self):
        self.is_locked = True

    def action_unlock(self):
        self.is_locked = False

    def write(self, vals):
        # Prevent moving locked records
        if 'day_of_week' in vals or 'start_slot' in vals:
            for record in self:
                if record.is_locked:
                    raise UserError('Jadwal terkunci tidak dapat dipindah.')
        return super().write(vals)
```

### E11 — Courses

```python
# models/course.py
class Course(models.Model):
    _name        = 'omnitags.course'
    _description = 'Courses'

    code         = fields.Char(required=True)
    name         = fields.Char(required=True)
    sks          = fields.Integer(default=2)
    requires_lab = fields.Boolean(default=False)
    active       = fields.Boolean(default=True)
```

### The `active` Field = CI3 `deleted_at`

Odoo's ORM automatically filters out records where `active=False` in all search
operations. Set `active=False` instead of setting `deleted_at`. No code changes needed.

```python
record.active = False  # equivalent to soft_delete in CI3
```

## Optimizer Wizard (Replaces SchedulingController::optimize)

```python
# wizards/optimize_wizard.py
from odoo import models, fields, api
from odoo.exceptions import UserError

class OptimizeWizard(models.TransientModel):
    _name        = 'omnitags.optimize.wizard'
    _description = 'Optimize Schedule'

    semester_id = fields.Many2one('omnitags.semester', string='Semester', required=True)

    def action_optimize(self):
        semester = self.semester_id
        ScheduledClass = self.env['omnitags.scheduled.class']

        # 1. Delete non-locked entries
        ScheduledClass.search([
            ('id_semester', '=', semester.id),
            ('is_locked', '=', False),
        ]).unlink()

        # 2. Reserve locked slot matrix
        lecturer_slots = {}
        room_slots     = {}

        for sc in ScheduledClass.search([
            ('id_semester', '=', semester.id),
            ('is_locked', '=', True),
        ]):
            self._mark_slots(
                lecturer_slots, room_slots,
                sc.id_course_offering.id_lecturer.id,
                sc.id_room.id,
                int(sc.day_of_week),
                sc.start_slot,
                sc.sks,
            )

        # 3. Greedy assignment
        offerings = self.env['omnitags.course.offering'].search([
            ('id_semester', '=', semester.id),
        ]).sorted(key=lambda o: o.id_course.sks, reverse=True)

        successful = 0
        failed     = 0

        for offering in offerings:
            # Skip if already has a locked record
            if ScheduledClass.search_count([
                ('id_course_offering', '=', offering.id),
                ('is_locked', '=', True),
            ]):
                continue

            duration    = max(1, offering.id_course.sks)
            needs_lab   = offering.id_course.requires_lab
            room_domain = [('type', '=', 'lab')] if needs_lab else []
            rooms       = self.env['omnitags.room'].search(room_domain)

            placed = False
            for day in range(1, 6):
                for slot in range(8 - duration + 1):
                    if not self._is_free(lecturer_slots, offering.id_lecturer.id, day, slot, duration):
                        continue
                    room = next(
                        (r for r in rooms if self._is_free(room_slots, r.id, day, slot, duration)),
                        None
                    )
                    if room:
                        ScheduledClass.create({
                            'id_semester':        semester.id,
                            'id_course_offering': offering.id,
                            'id_room':            room.id,
                            'day_of_week':        str(day),
                            'start_slot':         slot,
                            'is_locked':          False,
                        })
                        self._mark_slots(lecturer_slots, room_slots,
                                         offering.id_lecturer.id, room.id, day, slot, duration)
                        successful += 1
                        placed = True
                        break
                if placed:
                    break
            if not placed:
                failed += 1

        return {
            'type': 'ir.actions.client',
            'tag': 'display_notification',
            'params': {
                'title': 'Optimasi Selesai',
                'message': f'{successful} berhasil, {failed} gagal.',
                'sticky': True,
                'type': 'success' if failed == 0 else 'warning',
            },
        }

    def _mark_slots(self, lec_slots, rm_slots, lec_id, room_id, day, start, duration):
        for s in range(start, start + duration):
            key = f'{day}:{s}'
            lec_slots.setdefault(lec_id, set()).add(key)
            rm_slots.setdefault(room_id, set()).add(key)

    def _is_free(self, slot_map, entity_id, day, start, duration):
        occupied = slot_map.get(entity_id, set())
        return all(f'{day}:{s}' not in occupied for s in range(start, start + duration))
```

## Views (XML)

```xml
<!-- views/scheduled_class_views.xml -->
<odoo>
  <!-- List view (replaces DataTable) -->
  <record id="view_scheduled_class_list" model="ir.ui.view">
    <field name="name">omnitags.scheduled.class.list</field>
    <field name="model">omnitags.scheduled.class</field>
    <field name="arch" type="xml">
      <list string="Scheduled Classes">
        <field name="id_semester"/>
        <field name="id_course_offering"/>
        <field name="id_room"/>
        <field name="day_of_week"/>
        <field name="start_slot"/>
        <field name="is_locked" widget="boolean_toggle"/>
        <button name="action_lock"   type="object" string="Kunci"  class="btn-warning"
                attrs="{'invisible': [('is_locked','=',True)]}"/>
        <button name="action_unlock" type="object" string="Buka"   class="btn-secondary"
                attrs="{'invisible': [('is_locked','=',False)]}"/>
      </list>
    </field>
  </record>

  <!-- Form view (replaces ubah modal) -->
  <record id="view_scheduled_class_form" model="ir.ui.view">
    <field name="name">omnitags.scheduled.class.form</field>
    <field name="model">omnitags.scheduled.class</field>
    <field name="arch" type="xml">
      <form string="Scheduled Class">
        <sheet>
          <group>
            <field name="id_semester"/>
            <field name="id_course_offering"/>
            <field name="id_room"/>
            <field name="day_of_week"/>
            <field name="start_slot"/>
            <field name="is_locked"/>
          </group>
        </sheet>
      </form>
    </field>
  </record>

  <!-- Action for optimizer wizard -->
  <record id="action_optimize_wizard" model="ir.actions.act_window">
    <field name="name">Optimasi Jadwal</field>
    <field name="res_model">omnitags.optimize.wizard</field>
    <field name="view_mode">form</field>
    <field name="target">new</field>
  </record>
</odoo>
```

## Security (ACL)

```csv
<!-- security/ir.model.access.csv -->
id,name,model_id:id,group_id:id,perm_read,perm_write,perm_create,perm_unlink
access_scheduled_class_admin,scheduled_class_admin,model_omnitags_scheduled_class,base.group_system,1,1,1,1
access_scheduled_class_user,scheduled_class_user,model_omnitags_scheduled_class,base.group_user,1,0,0,0
```

## Drag-and-Drop Grid

Odoo's built-in **Calendar view** can show scheduled classes as events:

```xml
<record id="view_scheduled_class_calendar" model="ir.ui.view">
  <field name="name">omnitags.scheduled.class.calendar</field>
  <field name="model">omnitags.scheduled.class</field>
  <field name="arch" type="xml">
    <calendar string="Schedule" date_start="start_slot" color="id_room">
      <field name="id_course_offering"/>
    </calendar>
  </field>
</record>
```

For the exact day×slot grid, you would write a custom **OWL component** (Odoo's
frontend framework, similar to React). This is advanced Odoo development.
Use the Calendar view as a starting point.

## Migration Steps (Ordered)

```
1. Install Odoo 17 locally, set up with PostgreSQL
2. Create module skeleton: mkdir addons/omnitags_scheduling, add __manifest__.py
3. Write Python models for E8→E13 in order (referenced models first)
4. Run: ./odoo-bin -d omnitags_db -u omnitags_scheduling
5. Import existing data: write a migration script using Odoo's XML-RPC API
   or import via Odoo's built-in CSV import (Settings → Import)
6. Write the OptimizeWizard
7. Add XML views (list, form, menus) for each model
8. Set up ACL in security/ir.model.access.csv
9. Test: install module, create a semester, add offerings, run optimizer
10. Optional: OWL timetable widget for drag-and-drop grid
```

### Data Import via Odoo XML-RPC (Python script)

```python
import xmlrpc.client, json, mysql.connector

# Connect to old MySQL
old_db = mysql.connector.connect(host='localhost', user='root', database='omnitags_db')

# Connect to new Odoo
url     = 'http://localhost:8069'
db_name = 'omnitags_odoo'
uid     = xmlrpc.client.ServerProxy(f'{url}/xmlrpc/2/common').authenticate(
              db_name, 'admin@example.com', 'password', {})
models  = xmlrpc.client.ServerProxy(f'{url}/xmlrpc/2/object')

# Example: import semesters
cursor = old_db.cursor(dictionary=True)
cursor.execute("SELECT * FROM e8_semesters WHERE deleted_at IS NULL")
for row in cursor.fetchall():
    models.execute_kw(db_name, uid, 'password',
        'omnitags.semester', 'create', [{
            'name':      row['name'],
            'year':      row['year'],
            'term':      row['term'],
            'is_active': bool(row['is_active']),
        }])
```
