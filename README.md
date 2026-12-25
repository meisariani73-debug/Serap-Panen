# Serap Panen
Prototipe penyerapan bertingkat berbasis permintaan untuk hortikultura. Belum diuji dengan pengguna. Data contoh bersifat fiktif.

## Jalankan (mode demo)
Buka `index.html` lewat server lokal: `python3 -m http.server`, lalu buka http://localhost:8000

## Aktifkan login dan basis data
1. Buat proyek di supabase.com.
2. Jalankan `schema.sql` di SQL Editor.
3. Isi `config.js` dengan Project URL dan kunci anon.
4. Daftar lewat aplikasi, lalu tambahkan akun ke tabel `anggota` (lihat baris akhir schema.sql).

## Terbitkan
Unggah semua berkas ke repositori GitHub publik, lalu Settings > Pages > Deploy from a branch > main.
Di Supabase, isi Authentication > URL Configuration dengan alamat GitHub Pages.

## Batasan
Semua anggota dapat melihat semua entri. Kuota pesanan belum dikunci terhadap persetujuan serentak. Peta memakai lokasi perkiraan.
Ubin peta dari OpenStreetMap; patuhi kebijakan pemakaiannya.

Dibuat dengan bantuan AI. Lisensi MIT.
