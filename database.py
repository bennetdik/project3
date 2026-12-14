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


def muat_kategori():
    """Mengambil nama seluruh kategori alat (urutan sesuai id)."""
    with _cursor() as cursor:
        cursor.execute(
            "SELECT nama_kategori FROM kategori_alat ORDER BY id_kategori"
        )
        return [baris[0] for baris in cursor.fetchall()]


def tambah_kategori(nama_kategori):
    """Menambahkan satu kategori alat baru ke database."""
    with _cursor(commit=True) as cursor:
        cursor.execute(
            "INSERT INTO kategori_alat (nama_kategori) VALUES (%s)",
            (nama_kategori,),
        )


def muat_alat():
    """Mengambil seluruh alat beserta nama kategorinya.

    Setiap baris berisi: kode, nama, nama_kategori, kondisi, tersedia.
    """
    with _cursor() as cursor:
        cursor.execute(
            "SELECT a.kode, a.nama, k.nama_kategori, a.kondisi, a.tersedia "
            "FROM alat a JOIN kategori_alat k "
            "ON a.id_kategori = k.id_kategori "
            "ORDER BY a.kode"
        )
        return cursor.fetchall()


def tambah_alat(kode, nama, nama_kategori, kondisi, tersedia):
    """Menambahkan satu alat baru; kategori harus sudah ada di database."""
    with _cursor(commit=True) as cursor:
        cursor.execute(
            "INSERT INTO alat (kode, nama, id_kategori, kondisi, tersedia) "
            "SELECT %s, %s, id_kategori, %s, %s FROM kategori_alat "
            "WHERE nama_kategori = %s",
            (kode, nama, kondisi, int(tersedia), nama_kategori),
        )
        if cursor.rowcount == 0:
            raise DatabaseError(
                f"Kategori '{nama_kategori}' tidak ditemukan di database."
            )


def perbarui_alat(kode, kondisi, tersedia):
    """Memperbarui kondisi dan ketersediaan satu alat."""
    with _cursor(commit=True) as cursor:
        cursor.execute(
            "UPDATE alat SET kondisi = %s, tersedia = %s WHERE kode = %s",
            (kondisi, int(tersedia), kode),
        )


def hapus_alat(kode):
    """Menghapus alat bila tidak punya riwayat peminjaman di database."""
    with _cursor(commit=True) as cursor:
        cursor.execute(
            "SELECT COUNT(*) FROM detail_peminjaman WHERE kode_alat = %s",
            (kode,),
        )
        jumlah_detail = cursor.fetchone()[0]
        if jumlah_detail:
            raise DatabaseError(
                f"Alat {kode} tercatat pada {jumlah_detail} riwayat "
                f"peminjaman di database sehingga tidak dapat dihapus."
            )

        cursor.execute("DELETE FROM alat WHERE kode = %s", (kode,))
        return cursor.rowcount


def nomor_transaksi_terakhir():
    """Mengambil angka terbesar dari ID transaksi (T013 -> 13), 0 bila kosong."""
    with _cursor() as cursor:
        cursor.execute(
            "SELECT COALESCE(MAX(CAST(SUBSTRING(id_transaksi, 2) "
            "AS UNSIGNED)), 0) FROM transaksi_peminjaman"
        )
        return int(cursor.fetchone()[0])


def muat_transaksi():
    """Mengambil seluruh transaksi beserta detail alatnya.

    Setiap elemen berisi: id_transaksi, nim_peminjam, tgl_pinjam,
    tgl_tenggat, status, dan list detail [(kode_alat, status_alat), ...].
    """
    with _cursor() as cursor:
        cursor.execute(
            "SELECT id_transaksi, nim_peminjam, tgl_pinjam, tgl_tenggat, "
            "status FROM transaksi_peminjaman "
            "ORDER BY CAST(SUBSTRING(id_transaksi, 2) AS UNSIGNED), "
            "id_transaksi"
        )
        daftar_transaksi = cursor.fetchall()
        cursor.execute(
            "SELECT id_transaksi, kode_alat, status_alat "
            "FROM detail_peminjaman ORDER BY id_detail"
        )
        daftar_detail = cursor.fetchall()

    detail_per_transaksi = {}
    for id_transaksi, kode_alat, status_alat in daftar_detail:
        detail_per_transaksi.setdefault(id_transaksi, []).append(
            (kode_alat, status_alat)
        )
    return [
        (id_trx, nim, tgl_pinjam, tgl_tenggat, status,
         detail_per_transaksi.get(id_trx, []))
        for id_trx, nim, tgl_pinjam, tgl_tenggat, status in daftar_transaksi
    ]


def tambah_transaksi(id_transaksi, nim, tgl_pinjam, tgl_tenggat, status,
                     daftar_alat):
    """Menyimpan transaksi baru, detail alatnya, dan status alat sekaligus.

    ``daftar_alat`` berisi tuple (kode, kondisi, tersedia). Semua perintah
    dijalankan dalam satu transaksi database: bila salah satu gagal, tidak
    ada data yang tersimpan.
    """
    with _cursor(commit=True) as cursor:
        cursor.execute(
            "INSERT INTO transaksi_peminjaman "
            "(id_transaksi, nim_peminjam, tgl_pinjam, tgl_tenggat, status) "
            "VALUES (%s, %s, %s, %s, %s)",
            (id_transaksi, nim, tgl_pinjam, tgl_tenggat, status),
        )
        cursor.executemany(
            "INSERT INTO detail_peminjaman "
            "(id_transaksi, kode_alat, status_alat) VALUES (%s, %s, %s)",
            [(id_transaksi, kode, "dipinjam") for kode, _, _ in daftar_alat],
        )
        cursor.executemany(
            "UPDATE alat SET kondisi = %s, tersedia = %s WHERE kode = %s",
            [(kondisi, int(tersedia), kode)
             for kode, kondisi, tersedia in daftar_alat],
        )


def simpan_pengembalian(id_transaksi, kode_alat, status_transaksi,
                        kondisi, tersedia):
    """Menyimpan pengembalian satu alat dalam satu transaksi database."""
    with _cursor(commit=True) as cursor:
        cursor.execute(
            "UPDATE detail_peminjaman SET status_alat = %s "
            "WHERE id_transaksi = %s AND kode_alat = %s "
            "AND status_alat = %s",
            ("dikembalikan", id_transaksi, kode_alat, "dipinjam"),
        )
        if cursor.rowcount == 0:
            raise DatabaseError(
                f"Alat {kode_alat} pada transaksi {id_transaksi} tidak "
                f"ditemukan di database atau sudah dikembalikan."
            )
        cursor.execute(
            "UPDATE transaksi_peminjaman SET status = %s "
            "WHERE id_transaksi = %s",
            (status_transaksi, id_transaksi),
        )
        cursor.execute(
            "UPDATE alat SET kondisi = %s, tersedia = %s WHERE kode = %s",
            (kondisi, int(tersedia), kode_alat),
        )