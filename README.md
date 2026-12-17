# KopiKu

## Deploy ke Vercel

Proyek ini dibuild sebagai Flutter Web. Konfigurasi Vercel ada di `vercel.json`;
build script mengunduh Flutter 3.47.5, mengambil dependency, lalu menghasilkan
file situs di `build/web`.

1. Push repository ke GitHub.
2. Di Vercel, pilih **Add New → Project** lalu import repository ini.
3. Biarkan Root Directory di `.` dan gunakan pengaturan build dari `vercel.json`.
4. Tekan **Deploy**. Tidak perlu menambahkan environment variable.

Untuk deploy lewat CLI, install Vercel CLI lalu jalankan `vercel` untuk preview
atau `vercel --prod` untuk production. Perintah tersebut akan memakai build
script yang sama.
