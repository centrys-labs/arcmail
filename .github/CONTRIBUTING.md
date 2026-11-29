# Contributing to mumail

Repositori: `centrys-labs/arcmail`

## Alur Branch (Git Workflow)

- `main` — Branch produksi/rilis. Terproteksi: hanya menerima Pull Request dari `staging` (atau `hotfix/*`) dengan CI hijau.
- `staging` — Branch integrasi harian. Semua fitur dan perbaikan masuk ke sini terlebih dahulu melalui Pull Request.
- Branch kerja:
  - `feat/<nama>` — fitur baru (cabang dari `staging`, PR ke `staging`)
  - `fix/<nama>` — perbaikan bug (cabang dari `staging`, PR ke `staging`)
  - `chore/<nama>` — pemeliharaan/konfigurasi (cabang dari `staging`, PR ke `staging`)
  - `hotfix/<nama>` — perbaikan darurat produksi (cabang dari `main`, PR ke `main`, lalu sinkronkan ke `staging`)

## Setup Lokal

1. Install dependensi:
   ```bash
   pnpm install
   ```
2. Siapkan `.env.local` (salin dari `.env.example` dan isi kredensial yang diperlukan).
3. Jalankan database lokal & dev server:
   ```bash
   pnpm docker:db:up
   pnpm run dev
   ```

## Pemeriksaan Sebelum PR

- Lint: `pnpm dlx oxlint@latest --deny-warnings`
- Build frontend: `pnpm build:frontend`
- Pastikan tidak ada file sensitif (`.env.local`, token, atau kredensial) yang ikut ter-commit.
