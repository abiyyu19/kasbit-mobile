# Kasbit — Product Plan & Development Roadmap

Dokumen ini merangkum konteks bisnis, arsitektur sistem, dan tahapan pengembangan **Kasbit** (`com.bitterbuilt.kasbit`) agar dapat langsung dijadikan acuan di setiap sesi pengembangan.

---

## 1. Konteks Produk (Basis: `Pencatatan 2026`)

Kasbit adalah aplikasi pencatatan keuangan pribadi (**offline-first**) yang menggantikan alur spreadsheet `Pencatatan 2026`, sekaligus disiapkan untuk digabung dengan modul rencana masa depan (dimulai dari sub-modul **Wedding Plan: Tabungan Nikah**).

### Domain & Alur Inti yang Diadopsi
1. **Siklus Gajian (Custom Billing Cycle)**: Periode pencatatan mengikuti tanggal gajian (bukan mutlak tanggal 1–30 kalender).
2. **Pemasukan**: Memisahkan `Gaji Bulan Ini` dan `Lembur / SPPD`.
3. **Budgeting 2-Tier**:
   - **Budgeting Utama**: Pos *essential* & rutin (termasuk alokasi `Tabungan Nikah`).
   - **Budgeting Sekunder**: Pos dinamis yang berubah tiap bulan (`Cicilan`, `Hutang/Kasbon`, tambahan tabungan, dll.).
4. **Initial Cut**: Memisahkan `Potongan Tetap`, `Cicilan`, dan `Tabungan`.
5. **Multi-Wallet & Sub-Kantong**: Mendukung rekening utama (BCA, Mandiri, Jago, BNI, Superbank, Cash, Shopeepay) beserta sub-kantong/pocket (mis. *Jago Utama*, *Jago Nabung*, *Jago Entertain*, *Jago Tabungan Nikah*).
6. **Transaksi Harian & Split Payment**:
   - Satu transaksi dapat dibayar dari **1 atau lebih kantong** (*split payment*).
   - Status pembayaran: `Lunas`, `Sebagian`, `Belom`.
7. **Talangan / Hutang Antar Rekening ("Ganti Bulan Depan")**: Transaksi yang ditalangi rekening lain ditandai target rekening penggantinya (`reimburse_to_wallet_id`) agar otomatis menjadi pos `Hutang` pada budgeting siklus berikutnya.
8. **Cicilan Jangka Panjang**: Tracker target kewajiban (target nominal, cicilan/bulan, estimasi selesai, sisa, dan histori pembayaran).
9. **Wedding Plan (Fase 1: Tabungan Nikah)**: *Goal-based savings* yang terhubung langsung ke kantong khusus dan alokasi `Budgeting Utama` (target dana, progress, estimasi tercapai, histori setoran).

---

## 2. Strategi Arsitektur & Sync

- **Mobile First (Offline-First)**: Bangun dan pakai aplikasi mobile dengan **Drift (SQLite)** terlebih dahulu agar alur data tervalidasi lewat pemakaian nyata sebelum membangun backend.
- **Home Server Backend (Fase Lanjutan)**: Backend API akan di-host di home server (`bitterbuilt.my.id`, mis. `api.kasbit.bitterbuilt.my.id/api/v1`).
- **Kontrak Sync Wajib di Setiap Entitas Persisten**:
  - `id`: `String` (UUID v4)
  - `createdAt`: `DateTime` (UTC)
  - `updatedAt`: `DateTime` (UTC)
  - `deletedAt`: `DateTime?` (soft delete)
  - `syncStatus`: `SyncStatus` (`pending`, `synced`, `conflict`)

---

## 3. Catatan Design System

- **Brand Color**: Kasbit Indigo (`ColorPalette.brand10`–`brand100`) di `lib/app/style/color/color_palette.dart`.
- **Semantic Colors**: `green` (pemasukan/lunas/aman), `red` (pengeluaran/over-budget), `yellow` (sebagian/belom/talangan), `blue` (tabungan/goal/info).
- **Tipografi Angka**: Wajib gunakan `FontFeature.tabularFigures()` pada `AppTextTheme` untuk semua nominal `Rp` dan persentase.

---

## 4. Status Saat Ini (Sudah Selesai)

- [x] Setup project Very Good CLI (`com.bitterbuilt.kasbit`) + FVM Flutter `3.50.1`
- [x] `AGENTS.md` (standar struktur `tfa_mobile` + coding guidelines modul `ers`)
- [x] Skill `.agents/skills/new-feature/SKILL.md` (template generator modul)
- [x] `lib/core/` (`Result<T>`, `Failure`, `ViewStatus`, `typedefs`)
- [x] `lib/app/style/` (`ColorPalette`, `AppSpacing`, `AppCornerRadius`, `AppFontSize`)
- [x] GitHub Actions `.github/workflows/mobile_ci.yml` + workflow branch `development` → `staging` → `main`
- [x] **Tahap 1 (`feat/mobile-core-setup`)**: Dependencies inti (`get_it`, `freezed`, `json_serializable`, `drift`, `sqlite3_flutter_libs`, `path_provider`, `uuid`), konfigurasi `l10n` Bahasa Indonesia (`app_id.arb`), `AppTextTheme` (`tabularFigures`) & `AppTheme`, `AppRouter`, `SyncColumns` + `AppDatabase` (Drift), dan `get_it` DI (`configureDependencies`)

---

## 5. Roadmap Eksekusi Berikutnya

Setiap tahap dikerjakan di branch baru dari `development` (format: `feat/mobile-<fitur>`) dan mengikuti pengerjaan fase per fase di `AGENTS.md`.

### Tahap 1 — Fondasi Aplikasi & Local Database (`feat/mobile-core-setup`) *(Selesai)*
- [x] Tambah dependencies inti: `get_it`, `auto_route`, `freezed_annotation`, `json_annotation`, `drift`, `sqlite3_flutter_libs`, `path_provider`, `uuid`, `intl` (+ dev: `build_runner`, `auto_route_generator`, `freezed`, `json_serializable`, `drift_dev`).
- [x] Konfigurasi `l10n` khusus Bahasa Indonesia (`app_id.arb`).
- [x] Lengkapi `lib/app/style/` (`AppTextTheme` dengan `tabularFigures`, `AppTheme`), `lib/app/di/`, `lib/app/router/` (`AppRouter`), dan `lib/core/database/` (skema Drift).

### Tahap 2 — Modul Inti `Pencatatan 2026`
1. **`feat/mobile-wallets`**: Master kategori, rekening utama, dan sub-kantong beserta saldo & mutasi.
2. **`feat/mobile-finance-cycle`**: Siklus gajian, input gaji & lembur/SPPD, Budgeting Utama & Sekunder, serta Initial Cut.
3. **`feat/mobile-transactions`**: Input pengeluaran cepat, dukungan *split payment*, status `Lunas/Sebagian/Belom`, dan pencatatan talangan antar rekening.
4. **`feat/mobile-installments`**: Tracker cicilan jangka panjang dan histori pembayarannya.

### Tahap 3 — Sub-Modul Wedding Plan (`feat/mobile-wedding-savings`)
- Implementasi modul `wedding_plan` (Fase 1: Tabungan Nikah) terintegrasi dengan kantong & alokasi `Budgeting Utama`.

### Tahap 4 — Backend API & Sync Engine (Home Server)
- Susun API Contract (`/api/v1/sync/push`, `/api/v1/sync/pull`, dan endpoint per domain) di `../docs/`.
- Bangun backend di `../backend/` dan deploy ke home server (`bitterbuilt.my.id`).
- Tambahkan `RemoteDataSource` & `SyncService` pada `mobile/`.
