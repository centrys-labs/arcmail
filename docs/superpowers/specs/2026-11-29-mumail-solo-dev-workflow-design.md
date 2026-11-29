# Desain Workflow & Setup Repo Solo Dev — mumail

Tanggal: 2026-11-29
Repositori: `centrys-labs/arcmail` (`mumail`)

## 1. Tujuan
Menyiapkan alur kerja Git dan konfigurasi `.github/` yang rapi, aman, dan realistis untuk solo developer pada repositori **mumail**:
- Mencegah perubahan langsung masuk ke `main` tanpa proses Pull Request dan pengecekan CI.
- Memisahkan integrasi fitur harian (`staging`) dari kode siap rilis (`main`).
- Membersihkan workflow dan template bawaan upstream (`Mail-0/Zero`, `0.email`) agar selaras dengan branding **mumail** dan tidak menghasilkan check CI yang gagal karena secret/layanan upstream yang tidak dipakai.
- Belum menyertakan auto-deployment ke Cloudflare (deploy tetap manual/lokal untuk saat ini).

## 2. Struktur Branch & Alur Kerja
- **`main`**: Branch produksi/rilis. Hanya menerima merge dari `staging` (atau `hotfix/*` jika mendesak) melalui Pull Request.
- **`staging`**: Branch integrasi harian, dibuat dari `main`. Semua fitur dan perbaikan digabungkan ke sini terlebih dahulu melalui Pull Request.
- **Branch kerja**:
  - `feat/<topik>` — pengembangan fitur baru (bercabang dari `staging`, PR ke `staging`).
  - `fix/<topik>` — perbaikan bug (bercabang dari `staging`, PR ke `staging`).
  - `chore/<topik>` — pemeliharaan, config, dokumentasi (bercabang dari `staging`, PR ke `staging`).
  - `hotfix/<topik>` — perbaikan darurat di produksi (bercabang dari `main`, PR ke `main` lalu disinkronkan kembali ke `staging`).

## 3. Aturan Perlindungan Branch (GitHub Rulesets)
Diterapkan pada `main` dan `staging`:
- **Blokir direct push** ke `main` dan `staging`.
- **Blokir force push** dan **blokir penghapusan branch**.
- **Wajib Pull Request** sebelum merge ke `main` atau `staging`.
- **Required approvals = 0** (agar solo developer tidak terkunci karena GitHub melarang self-approval).
- **Wajib status check CI hijau** (`Lint & Build` / workflow `ci.yml`) sebelum tombol Merge aktif.

*Catatan implementasi:* Karena `gh` CLI belum terautentikasi di mesin lokal, pemasangan ruleset di GitHub dilakukan setelah `gh auth login` (lewat GitHub API) atau secara manual melalui menu **Settings → Rules → Rulesets** di GitHub.

## 4. Perapihan GitHub Actions (`.github/workflows/`)
1. **Pertahankan & tingkatkan `.github/workflows/ci.yml`**:
   - Trigger pada `pull_request` dengan target branch `staging` dan `main`, serta `workflow_dispatch`.
   - Menjalankan `oxlint` (`pnpm dlx oxlint@latest --deny-warnings`) dan build/typecheck yang valid di GitHub runner (memanfaatkan RAM runner 7 GB sehingga tidak terkena OOM seperti mesin lokal).
2. **Hapus `.github/workflows/lingo-dev.yml`**:
   - Bergantung pada `secrets.LINGODOTDEV_API_KEY` dan otomatis membuat PR lokalisasi setiap push ke `staging`. Tanpa secret tersebut, workflow selalu gagal.
3. **Hapus `.github/workflows/deploy-to-prod-command.yml`**:
   - Menggunakan `git push --force-with-lease origin main` via komentar `/deploy`, yang bertentangan dengan aturan anti force-push pada `main` dan tidak diperlukan untuk mode deploy manual.
4. **Hapus `.github/workflows/sync-production.yml`**:
   - Otomatis membuka PR `staging -> main` setiap kali ada push ke `staging` dengan instruksi `/deploy`. Untuk solo developer, PR `staging -> main` cukup dibuka secara manual saat siap rilis.

## 5. Perapihan Branding `mumail` di `.github/`
- **`.github/PULL_REQUEST_TEMPLATE.md`**: Ganti template panjang upstream (larangan AI dan tautan ke `Mail-0/Zero`) dengan template ringkas untuk solo dev **mumail** (Ringkasan, Jenis Perubahan, Verifikasi).
- **`.github/ISSUE_TEMPLATE/bug_report.yml`**: Ganti nama/referensi `Zero` atau `0.email` menjadi **mumail**.
- **`.github/CONTRIBUTING.md`**: Sesuaikan referensi proyek/repositori dari `Mail-0/Zero` / `0.email` menjadi **mumail** (`centrys-labs/arcmail`) serta alur PR ke `staging`.

## 6. Di Luar Cakupan (Out of Scope)
- Pengaturan auto-deploy Cloudflare Workers/Pages dari GitHub Actions.
- Perubahan kode aplikasi, skema database, atau `wrangler.jsonc`.
- Penghapusan atau modifikasi `.env.local` pengguna.
