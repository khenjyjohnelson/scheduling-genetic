"""
SQLAlchemy ORM Models
=====================
Models for the me_college_8_scheduling database tables E8–E14.
Matches the actual DB schema with soft-delete support.
"""

from sqlalchemy import Column, BigInteger, SmallInteger, String, Boolean, Date, DateTime, ForeignKey
from sqlalchemy import Integer as SAInteger
from sqlalchemy.orm import relationship
from database import Base


class Semester(Base):
    __tablename__ = "e8_semesters"

    id = Column(BigInteger, primary_key=True, autoincrement=True)
    name = Column(String(255), nullable=False)
    year = Column(SmallInteger, nullable=False)
    term = Column(String(32), nullable=False)
    starts_on = Column(Date, nullable=True)
    ends_on = Column(Date, nullable=True)
    is_active = Column(Boolean, default=False)
    created_at = Column(DateTime, nullable=True)
    updated_at = Column(DateTime, nullable=True)
    updated_by = Column(String(255), nullable=True)
    deleted_at = Column(DateTime, nullable=True)


class Lecturer(Base):
    __tablename__ = "e9_lecturers"

    id = Column(BigInteger, primary_key=True, autoincrement=True)
    nidn = Column(String(32), unique=True, nullable=False)
    name = Column(String(255), nullable=False)
    email = Column(String(255), nullable=True)
    max_daily_slots = Column(SmallInteger, default=8)
    created_at = Column(DateTime, nullable=True)
    updated_at = Column(DateTime, nullable=True)
    updated_by = Column(String(255), nullable=True)
    deleted_at = Column(DateTime, nullable=True)


class Room(Base):
    __tablename__ = "e10_rooms"

    id = Column(BigInteger, primary_key=True, autoincrement=True)
    code = Column(String(32), unique=True, nullable=False)
    name = Column(String(255), nullable=False)
    building = Column(String(255), nullable=True)
    capacity = Column(SmallInteger, default=40)
    type = Column(String(16), default="classroom")
    created_at = Column(DateTime, nullable=True)
    updated_at = Column(DateTime, nullable=True)
    updated_by = Column(String(255), nullable=True)
    deleted_at = Column(DateTime, nullable=True)


class Course(Base):
    __tablename__ = "e11_courses"

    id = Column(BigInteger, primary_key=True, autoincrement=True)
    code = Column(String(32), unique=True, nullable=False)
    name = Column(String(255), nullable=False)
    prodi = Column(String(100), nullable=True)
    fakultas = Column(String(100), nullable=True)
    sks = Column(SmallInteger, default=2)
    requires_lab = Column(Boolean, default=False)
    created_at = Column(DateTime, nullable=True)
    updated_at = Column(DateTime, nullable=True)
    updated_by = Column(String(255), nullable=True)
    deleted_at = Column(DateTime, nullable=True)


class CourseOffering(Base):
    __tablename__ = "e12_course_offerings"

    id = Column(BigInteger, primary_key=True, autoincrement=True)
    id_semester = Column(BigInteger, ForeignKey("e8_semesters.id"), nullable=False)
    id_course = Column(BigInteger, ForeignKey("e11_courses.id"), nullable=False)
    id_lecturer = Column(BigInteger, ForeignKey("e9_lecturers.id"), nullable=False)
    section = Column(String(50), nullable=True)
    enrolled_students = Column(SmallInteger, default=30)
    created_at = Column(DateTime, nullable=True)
    updated_at = Column(DateTime, nullable=True)
    updated_by = Column(String(255), nullable=True)
    deleted_at = Column(DateTime, nullable=True)

    course = relationship("Course", lazy="joined")
    lecturer = relationship("Lecturer", lazy="joined")
    semester = relationship("Semester", lazy="joined")


class ScheduledClass(Base):
    __tablename__ = "e13_scheduled_classes"

    id = Column(BigInteger, primary_key=True, autoincrement=True)
    id_semester = Column(BigInteger, ForeignKey("e8_semesters.id"), nullable=False)
    id_course_offering = Column(BigInteger, ForeignKey("e12_course_offerings.id"), nullable=False)
    id_room = Column(BigInteger, ForeignKey("e10_rooms.id"), nullable=False)
    id_lecturer = Column(BigInteger, ForeignKey("e9_lecturers.id"), nullable=False)
    day_of_week = Column(SmallInteger, nullable=False)       # 1=Monday ... 5=Friday
    start_slot = Column(SmallInteger, nullable=False)         # 0-7
    is_locked = Column(Boolean, default=False)
    created_at = Column(DateTime, nullable=True)
    updated_at = Column(DateTime, nullable=True)
    updated_by = Column(String(255), nullable=True)
    deleted_at = Column(DateTime, nullable=True)

    offering = relationship("CourseOffering", lazy="joined")
    room = relationship("Room", lazy="joined")
    lecturer = relationship("Lecturer", lazy="joined")


class FormP3Raw(Base):
    """
    Raw Form P3 import table (e14).
    Stores Excel data exactly as imported — NO foreign keys.
    Each row = one row from the Form P3 spreadsheet.
    The batch_id groups rows from the same import session.
    """
    __tablename__ = "e14_form_p3_raw"

    id = Column(String(10), primary_key=True)                     # CI3-compatible ID (e.g., '16001')
    batch_id = Column(String(64), nullable=False, index=True)    # groups rows from one import
    semester = Column(String(50), nullable=True)                  # "Semester" column
    kode_mk = Column(String(32), nullable=True)                  # "Kode MK"
    mata_kuliah = Column(String(255), nullable=True)              # "Mata Kuliah"
    sks = Column(String(10), nullable=True)                       # "sks" (text to handle non-numeric input)
    kelas_paralel = Column(String(100), nullable=True)            # "Kelas Paralel"
    dosen_pengampu = Column(String(500), nullable=True)           # "Dosen Pengampu"
    rps = Column(String(50), nullable=True)                       # "RPS (ada/tidak ada/revisi)"
    bahan_ajar = Column(String(50), nullable=True)                # "Bahan Ajar (ada/tidak ada/revisi)"
    buku_referensi = Column(String(50), nullable=True)            # "Buku Referensi (ada/tidak ada)"
    sarana_prasarana = Column(String(500), nullable=True)          # "Sarana Prasarana yang di perlukan"
    keterangan_tambahan = Column(String(1000), nullable=True)     # "Keterangan Tambahan"
    created_at = Column(DateTime, nullable=True)
    updated_at = Column(DateTime, nullable=True)
    updated_by = Column(String(255), nullable=True)
    deleted_at = Column(DateTime, nullable=True)
