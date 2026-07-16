# Migrating Omnitags → Next.js 14 (Full JavaScript Stack)

## When to Choose This Path

- You want a **decoupled frontend** and a clean REST/GraphQL API
- Your team is stronger in JavaScript/TypeScript than PHP
- You plan to ship a **mobile app** (Flutter/React Native) consuming the same API
- You want modern UI patterns: React Server Components, edge deployment, streaming

## Architecture Overview

```
Next.js 14 (App Router)
├── app/  ← React Server Components (pages, layouts)
├── components/  ← Client components (drag-drop, modals, DataTable)
└── app/api/  ← Route Handlers (replaces CI3 controllers)
        ↓
   Prisma ORM  (replaces CI3 models)
        ↓
   MySQL / MariaDB (same database, unchanged)
```

## The Alias System → Prisma Schema

The JSON alias file becomes a **Prisma schema** with real typed models:

```prisma
// prisma/schema.prisma

model Semester {
  id         String    @id
  name       String
  year       Int
  term       String
  starts_on  DateTime?
  ends_on    DateTime?
  is_active  Boolean   @default(false)
  deleted_at DateTime?
  created_at DateTime  @default(now())

  // relations
  offerings        CourseOffering[]
  scheduledClasses ScheduledClass[]

  @@map("e8_semesters")
}

model Lecturer {
  id              String    @id
  nidn            String
  name            String
  email           String?
  max_daily_slots Int       @default(4)
  deleted_at      DateTime?

  offerings CourseOffering[]
  @@map("e9_lecturers")
}

model Room {
  id         String    @id
  code       String
  name       String
  building   String?
  capacity   Int       @default(0)
  type       RoomType  @default(classroom)
  deleted_at DateTime?

  scheduledClasses ScheduledClass[]
  @@map("e10_rooms")
}

enum RoomType { classroom lab }

model Course {
  id           String    @id
  code         String
  name         String
  sks          Int
  requires_lab Boolean   @default(false)
  deleted_at   DateTime?

  offerings    CourseOffering[]
  @@map("e11_courses")
}

model CourseOffering {
  id                String    @id
  id_semester       String
  id_course         String
  id_lecturer       String
  section           String?
  enrolled_students Int       @default(0)
  deleted_at        DateTime?

  semester    Semester @relation(fields: [id_semester], references: [id])
  course      Course   @relation(fields: [id_course], references: [id])
  lecturer    Lecturer @relation(fields: [id_lecturer], references: [id])
  scheduledClass ScheduledClass?

  @@map("e12_course_offerings")
}

model ScheduledClass {
  id                  String    @id
  id_semester         String
  id_course_offering  String    @unique
  id_room             String
  day_of_week         Int       // 1=Mon … 5=Fri
  start_slot          Int       // 0-indexed
  is_locked           Boolean   @default(false)
  updated_at          DateTime  @updatedAt
  updated_by          String?
  deleted_at          DateTime?

  semester       Semester       @relation(fields: [id_semester], references: [id])
  courseOffering CourseOffering @relation(fields: [id_course_offering], references: [id])
  room           Room           @relation(fields: [id_room], references: [id])

  @@map("e13_scheduled_classes")
}
```

> Run `npx prisma db pull` against the existing database to auto-generate this schema.

## API Routes (Replace CI3 Controllers)

Next.js `app/api/` Route Handlers map 1:1 to CI3 controller methods:

### GET — Public listing (`tabel_e13/index`)

```ts
// app/api/scheduled-classes/route.ts
import { NextRequest, NextResponse } from 'next/server';
import { prisma } from '@/lib/prisma';

export async function GET(req: NextRequest) {
  const { searchParams } = req.nextUrl;
  const semesterId = searchParams.get('id_semester');

  const results = await prisma.scheduledClass.findMany({
    where: {
      deleted_at: null,
      ...(semesterId ? { id_semester: semesterId } : {}),
    },
    include: {
      courseOffering: { include: { course: true, lecturer: true } },
      room: true,
    },
    orderBy: { id: 'desc' },
  });

  return NextResponse.json(results);
}
```

### POST — Add record (`tabel_e13/tambah`)

```ts
// app/api/scheduled-classes/route.ts (POST handler)
export async function POST(req: NextRequest) {
  // Auth check (replace with your auth solution, e.g. NextAuth)
  const session = await getServerSession(authOptions);
  if (session?.user.role !== 'admin') {
    return NextResponse.json({ error: 'Forbidden' }, { status: 403 });
  }

  const body = await req.json();
  const id   = await generateId('e13_scheduled_classes', 5, '13');

  const created = await prisma.scheduledClass.create({
    data: {
      id,
      id_semester:        body.id_semester,
      id_course_offering: body.id_course_offering,
      id_room:            body.id_room,
      day_of_week:        body.day_of_week,
      start_slot:         body.start_slot,
      updated_by:         session.user.id,
    },
  });

  return NextResponse.json(created, { status: 201 });
}
```

### PATCH — Move slot (drag-and-drop)

```ts
// app/api/scheduled-classes/[id]/move/route.ts
export async function PATCH(req: NextRequest, { params }: { params: { id: string } }) {
  const session = await getServerSession(authOptions);
  if (session?.user.role !== 'admin') {
    return NextResponse.json({ error: 'Forbidden' }, { status: 403 });
  }

  const { day_of_week, start_slot } = await req.json();

  const existing = await prisma.scheduledClass.findUnique({ where: { id: params.id } });
  if (!existing) return NextResponse.json({ error: 'Not found' }, { status: 404 });
  if (existing.is_locked) {
    return NextResponse.json({ message: 'Jadwal terkunci tidak dapat dipindah.' }, { status: 422 });
  }

  const updated = await prisma.scheduledClass.update({
    where: { id: params.id },
    data: { day_of_week, start_slot, updated_by: session.user.id },
  });

  return NextResponse.json(updated);
}
```

## The Drag-and-Drop Grid (React Component)

The CI3 view `#grid-view` becomes a React client component:

```tsx
// components/TimetableGrid.tsx
'use client';
import { useState } from 'react';

const DAY_LABELS = ['', 'Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat'];
const SLOTS = Array.from({ length: 8 }, (_, i) => i);

export function TimetableGrid({ classes }: { classes: ScheduledClass[] }) {
  const [dragId, setDragId] = useState<string | null>(null);

  const handleDrop = async (day: number, slot: number) => {
    if (!dragId) return;
    const res = await fetch(`/api/scheduled-classes/${dragId}/move`, {
      method: 'PATCH',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ day_of_week: day, start_slot: slot }),
    });
    if (res.ok) window.location.reload();
    else {
      const { message } = await res.json();
      alert(message);
    }
    setDragId(null);
  };

  const classAt = (day: number, slot: number) =>
    classes.filter(c => c.day_of_week === day && c.start_slot === slot);

  return (
    <div className="overflow-x-auto">
      <table className="table table-bordered">
        <thead className="thead-dark">
          <tr>
            <th>Slot</th>
            {[1,2,3,4,5].map(d => <th key={d}>{DAY_LABELS[d]}</th>)}
          </tr>
        </thead>
        <tbody>
          {SLOTS.map(slot => (
            <tr key={slot}>
              <td><strong>S{slot}</strong></td>
              {[1,2,3,4,5].map(day => (
                <td
                  key={day}
                  style={{ minWidth: 120, minHeight: 80, verticalAlign: 'top' }}
                  onDragOver={e => e.preventDefault()}
                  onDrop={() => handleDrop(day, slot)}
                >
                  {classAt(day, slot).map(sc => (
                    <div
                      key={sc.id}
                      draggable={!sc.is_locked}
                      onDragStart={() => setDragId(sc.id)}
                      style={{
                        background: sc.is_locked ? '#fff8e1' : '#e8f0fe',
                        cursor: sc.is_locked ? 'not-allowed' : 'grab',
                        padding: 4, marginBottom: 4, borderRadius: 4,
                        border: `1px solid ${sc.is_locked ? '#ffc107' : '#4285f4'}`,
                        fontSize: 11,
                      }}
                    >
                      <strong>{sc.courseOffering.course.code}</strong>
                      <div>{sc.courseOffering.lecturer.name}</div>
                      <div>{sc.room.code}</div>
                      {sc.is_locked && <span className="badge badge-warning">Kunci</span>}
                    </div>
                  ))}
                </td>
              ))}
            </tr>
          ))}
        </tbody>
      </table>
    </div>
  );
}
```

## Scheduling Optimizer → API Route + Background Job

```ts
// app/api/optimize/route.ts
import { NextRequest, NextResponse } from 'next/server';
import { prisma } from '@/lib/prisma';

export async function POST(req: NextRequest) {
  const { semesterId } = await req.json();

  // Same greedy algorithm — port from SchedulingController::optimize()
  // For production: offload to a worker queue (BullMQ, Inngest, etc.)
  const result = await runGreedyOptimizer(semesterId);

  return NextResponse.json({
    success: result.scheduled,
    failed:  result.failed,
    message: `${result.scheduled} berhasil, ${result.failed} gagal`,
  });
}

async function runGreedyOptimizer(semesterId: string) {
  // 1. Delete non-locked entries
  await prisma.scheduledClass.deleteMany({
    where: { id_semester: semesterId, is_locked: false },
  });

  // 2. Load locked entries → reserve slots
  const locked = await prisma.scheduledClass.findMany({
    where: { id_semester: semesterId, is_locked: true },
    include: { courseOffering: { include: { course: true } } },
  });

  const lecturerSlots: Record<string, Set<string>> = {};
  const roomSlots: Record<string, Set<string>> = {};

  for (const l of locked) {
    markSlots(lecturerSlots, roomSlots,
      l.courseOffering.id_lecturer, l.id_room,
      l.day_of_week, l.start_slot, l.courseOffering.course.sks);
  }

  // 3. Greedily assign
  const offerings = await prisma.courseOffering.findMany({
    where: { id_semester: semesterId, deleted_at: null },
    include: { course: true },
    orderBy: { course: { sks: 'desc' } },
  });

  let scheduled = 0, failed = 0;

  for (const offering of offerings) {
    const alreadyLocked = await prisma.scheduledClass.findFirst({
      where: { id_course_offering: offering.id, is_locked: true },
    });
    if (alreadyLocked) continue;

    const rooms = await prisma.room.findMany({
      where: {
        deleted_at: null,
        ...(offering.course.requires_lab ? { type: 'lab' } : {}),
      },
    });

    let placed = false;
    outer: for (let day = 1; day <= 5; day++) {
      for (let slot = 0; slot <= 7 - offering.course.sks; slot++) {
        if (isFree(lecturerSlots, offering.id_lecturer, day, slot, offering.course.sks) &&
            rooms.some(r => isFree(roomSlots, r.id, day, slot, offering.course.sks))) {
          const room = rooms.find(r => isFree(roomSlots, r.id, day, slot, offering.course.sks))!;
          await prisma.scheduledClass.create({
            data: {
              id: await generateId(5, '13'),
              id_semester: semesterId,
              id_course_offering: offering.id,
              id_room: room.id,
              day_of_week: day,
              start_slot: slot,
              is_locked: false,
            },
          });
          markSlots(lecturerSlots, roomSlots, offering.id_lecturer, room.id, day, slot, offering.course.sks);
          scheduled++;
          placed = true;
          break outer;
        }
      }
    }
    if (!placed) failed++;
  }

  return { scheduled, failed };
}
```

## Auth — NextAuth.js (replaces CI3 session)

```ts
// app/api/auth/[...nextauth]/route.ts
import NextAuth from 'next-auth';
import CredentialsProvider from 'next-auth/providers/credentials';
import { prisma } from '@/lib/prisma';
import bcrypt from 'bcrypt';

export const authOptions = {
  providers: [
    CredentialsProvider({
      credentials: { email: {}, password: {} },
      async authorize(credentials) {
        const user = await prisma.user.findUnique({
          where: { email: credentials.email }
        });
        if (!user || !await bcrypt.compare(credentials.password, user.password)) return null;
        return { id: user.id, name: user.name, role: user.role };
      },
    }),
  ],
  callbacks: {
    jwt({ token, user }) { if (user) token.role = user.role; return token; },
    session({ session, token }) { session.user.role = token.role; return session; },
  },
};

export const { GET, POST } = NextAuth(authOptions);
```

## DataTables — Keep or Replace?

DataTables works fine in Next.js with `'use client'` + `useEffect`:

```tsx
'use client';
import { useEffect, useRef } from 'react';
import 'datatables.net-bs4/css/dataTables.bootstrap4.min.css';

export function DataTable({ data }: { data: any[] }) {
  const tableRef = useRef<HTMLTableElement>(null);

  useEffect(() => {
    if (tableRef.current) {
      const $ = (window as any).$;
      $(tableRef.current).DataTable();
    }
  }, []);

  return <table ref={tableRef} className="table table-light" id="data">...</table>;
}
```

Or replace with **TanStack Table** (React-native, no jQuery required).

## Migration Steps (Ordered)

```
1. npx create-next-app@latest omnitags-next --typescript --app
2. npm install prisma @prisma/client next-auth bcrypt
3. npx prisma init → configure DATABASE_URL in .env
4. npx prisma db pull → generates schema from existing DB
5. npx prisma generate → generates TypeScript types
6. Copy views/contents/ as reference — rewrite as .tsx components
7. Port helpers (button, modal) as React components
8. Create API route for each CI3 controller method
9. Set up NextAuth with the existing user table
10. Implement TimetableGrid component for drag-and-drop
11. Test API routes with Postman before wiring up UI
```
