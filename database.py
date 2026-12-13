"""Koneksi database MySQL/MariaDB untuk data mahasiswa dan log aktivitas.

Database yang dipakai adalah ``project3_peminjamanalatlab``. Konfigurasi
dapat diubah lewat environment variable:

  DB_HOST      (default: 127.0.0.1)
  DB_PORT      (default: 3306)
  DB_USER      (default: root)
  DB_PASSWORD  (default: kosong)
  DB_NAME      (default: project3_peminjamanalatlab)

Contoh pemakaian di Windows (Command Prompt):
  set DB_PASSWORD=rahasia
  python main.py
"""

import os
from contextlib import contextmanager

try:
    import pymysql
    from pymysql import MySQLError
except ImportError:  # Pesan muncul saat program dijalankan.
    pymysql = None
    MySQLError = Exception

DB_HOST = os.getenv("DB_HOST", "127.0.0.1")
DB_PORT = int(os.getenv("DB_PORT", "3306"))
DB_USER = os.getenv("DB_USER", "root")
DB_PASSWORD = os.getenv("DB_PASSWORD", "")
DB_NAME = os.getenv("DB_NAME", "project3_peminjamanalatlab")


class DatabaseError(Exception):
    """Kesalahan database dengan pesan yang siap ditampilkan ke pengguna."""


def _koneksi():
    """Membuka koneksi baru ke database."""
    if pymysql is None:
        raise DatabaseError(
            "Driver PyMySQL belum terpasang. Jalankan: "
            "pip install -r requirements.txt"
        )

    try:
        return pymysql.connect(
            host=DB_HOST,
            port=DB_PORT,
            user=DB_USER,
            password=DB_PASSWORD,
            database=DB_NAME,
            charset="utf8mb4",
            autocommit=False,
        )
    except MySQLError as kesalahan:
        raise DatabaseError(
            f"Gagal terhubung ke database '{DB_NAME}' di "
            f"{DB_HOST}:{DB_PORT} sebagai '{DB_USER}'. "
            f"Pastikan server MySQL/MariaDB berjalan dan database sudah "
            f"diimpor dari project3_peminjamanalatlab.sql. "
            f"Detail: {kesalahan}"
        ) from kesalahan


@contextmanager
def _cursor(commit=False):
    """Menyediakan cursor, lalu commit/rollback dan menutup koneksi."""
    koneksi = _koneksi()
    try:
        with koneksi.cursor() as cursor:
            yield cursor
        if commit:
            koneksi.commit()
    except MySQLError as kesalahan:
        koneksi.rollback()
        raise DatabaseError(
            f"Operasi database gagal: {kesalahan}"
        ) from kesalahan
    finally:
        koneksi.close()


def muat_mahasiswa():
    """Mengambil seluruh data mahasiswa dari database."""
    with _cursor() as cursor:
        cursor.execute(
            "SELECT nim, nama, no_hp FROM mahasiswa ORDER BY nim"
        )
        return cursor.fetchall()


def tambah_mahasiswa(nim, nama, no_hp):
    """Menambahkan satu data mahasiswa ke database."""
    with _cursor(commit=True) as cursor:
        cursor.execute(
            "INSERT INTO mahasiswa (nim, nama, no_hp) VALUES (%s, %s, %s)",
            (nim, nama, no_hp),
        )


def hapus_mahasiswa(nim):
    """Menghapus mahasiswa bila tidak punya riwayat transaksi di database."""
    with _cursor(commit=True) as cursor:
        cursor.execute(
            "SELECT COUNT(*) FROM transaksi_peminjaman "
            "WHERE nim_peminjam = %s",
            (nim,),
        )
        jumlah_transaksi = cursor.fetchone()[0]
        if jumlah_transaksi:
            raise DatabaseError(
                f"Mahasiswa {nim} masih memiliki {jumlah_transaksi} riwayat "
                f"transaksi pada database sehingga tidak dapat dihapus."
            )

        cursor.execute("DELETE FROM mahasiswa WHERE nim = %s", (nim,))
        return cursor.rowcount


def muat_log():
    """Mengambil seluruh log aktivitas dari database (urutan terlama)."""
    with _cursor() as cursor:
        cursor.execute(
            "SELECT waktu, pesan FROM log_aktivitas ORDER BY id_log"
        )
        return cursor.fetchall()


def tambah_log(waktu, pesan):
    """Menyimpan satu log aktivitas ke database."""
    with _cursor(commit=True) as cursor:
        cursor.execute(
            "INSERT INTO log_aktivitas (waktu, pesan) VALUES (%s, %s)",
            (waktu, pesan),
        )
