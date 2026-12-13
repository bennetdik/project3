# Sistem Peminjaman Alat Laboratorium

## Penyimpanan Data

| Data | Penyimpanan |
| --- | --- |
| Mahasiswa | Tabel `mahasiswa` pada database `project3_peminjamanalatlab` |
| Log aktivitas | Tabel `log_aktivitas` pada database `project3_peminjamanalatlab` |
| Alat | `alat.csv` |
| Transaksi | `transaksi.csv` |

Data alat dan transaksi masih memakai file CSV. Koneksi database untuk
mahasiswa dan log aktivitas berada di `database.py`.

## Persiapan

1. Jalankan MySQL/MariaDB (misalnya dari XAMPP).
2. Buat database `project3_peminjamanalatlab`, lalu impor
   `project3_peminjamanalatlab.sql` melalui phpMyAdmin atau terminal:

   ```bash
   mysql -u root -p -e "CREATE DATABASE project3_peminjamanalatlab CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci"
   mysql -u root -p project3_peminjamanalatlab < project3_peminjamanalatlab.sql
   ```

3. Pasang driver database:

   ```bash
   pip install -r requirements.txt
   ```

4. Jalankan program:

   ```bash
   python main.py
   ```

## Konfigurasi Database

Default koneksi: `127.0.0.1:3306`, user `root`, password kosong, database
`project3_peminjamanalatlab`. Bila berbeda, atur environment variable
berikut sebelum menjalankan program.

| Variable | Default |
| --- | --- |
| `DB_HOST` | `127.0.0.1` |
| `DB_PORT` | `3306` |
| `DB_USER` | `root` |
| `DB_PASSWORD` | kosong |
| `DB_NAME` | `project3_peminjamanalatlab` |

Contoh di Windows:

```bat
set DB_PASSWORD=rahasia
python main.py
```

Contoh di Linux/macOS:

```bash
export DB_PASSWORD=rahasia
python main.py
```

## Catatan Penghapusan Mahasiswa

Mahasiswa tidak dapat dihapus jika masih memiliki transaksi aktif atau
masih tercatat pada tabel `transaksi_peminjaman` di database.
