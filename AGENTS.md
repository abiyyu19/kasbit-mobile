# Kasbit — Project Rules & Clean Architecture Guidelines

Dokumen ini adalah panduan resmi pengembangan project **Kasbit** (`com.bitterbuilt.kasbit`) dan template standar untuk seluruh project Flutter di bawah ekosistem `com.bitterbuilt`. Seluruh kode baru dan modifikasi wajib mengikuti aturan di bawah ini.

---

## 1. Ringkasan Project & Tech Stack

- **App Name**: Kasbit
- **Application ID**: `com.bitterbuilt.kasbit`
- **Flutter SDK**: FVM `3.50.1` (selalu awali perintah dengan `fvm flutter` / `fvm dart`)
- **Flavors**: `development`, `staging`, `production` (Very Good CLI setup)
- **Arsitektur Data**: **Offline-First** (Local SQLite/Drift sebagai *source of truth*) dengan kontrak data yang siap untuk sinkronisasi ke **Home Server API** (`bitterbuilt.my.id`).
- **State Management**: `flutter_bloc` (`Bloc` / `Cubit`) + `bloc_lint`
- **Codegen & Immutability**: `freezed` + `json_serializable` + `build_runner`
- **Navigation**: `auto_route`
- **Dependency Injection**: `get_it`
- **Functional Result**: `Result<T>` (`Ok<T>` / `Error<T>` sealed class) + `Failure` (tanpa `dartz`)
- **Linter**: `very_good_analysis`

---

## 2. Bahasa, Komentar & Alur Kerja AI

- **Bahasa Kode vs UI**:
  - Penamaan variabel, fungsi, class, file, folder, route, dan model wajib menggunakan **Bahasa Inggris**.
  - Teks yang tampil di UI wajib menggunakan mekanisme lokalisasi `.arb` (`l10n`), dengan target bahasa saat ini **Bahasa Indonesia (`app_id.arb`)**.
- **Preservasi Komentar Eksisting**: Dilarang menghapus komentar, docstring, atau inline comment yang sudah ada saat memodifikasi atau merefaktor kode.
- **Zero Unnecessary Comments**: Untuk kode baru, hindari komentar inline yang tidak esensial; buat kode terbaca mandiri lewat penamaan yang deskriptif.
- **Pengembangan Bertahap (Fase per Fase)**:
  1. Susun rencana fase kecil yang terukur (per layer atau per komponen) sebelum menulis kode.
  2. Eksekusi satu fase hingga tuntas sebelum pindah ke fase berikutnya.
  3. Di akhir setiap fase, jalankan `fvm dart run build_runner build --delete-conflicting-outputs` (jika menyentuh file codegen) dan `fvm flutter analyze`, lalu laporkan hasilnya.
- **Konfirmasi Sebelum Refaktor Besar**: Minta persetujuan user terlebih dahulu sebelum melakukan perubahan arsitektur atau refaktorisasi lintas file pada kode yang sudah berjalan.

---

## 3. Struktur Folder (TFA Mobile + ERS Clean Architecture)

```text
lib/
├── main_development.dart
├── main_staging.dart
├── main_production.dart
├── bootstrap.dart
├── l10n/
│   ├── l10n.dart
│   ├── arb/
│   │   └── app_id.arb
│   └── gen/
├── core/
│   ├── core.dart
│   ├── result/          # Result<T> (Ok / Error sealed class)
│   ├── error/           # Failure & Exception mapping
│   ├── enums/           # Global enums (e.g., ViewStatus)
│   ├── typedefs/
│   ├── extension/
│   ├── database/        # Local DB (Drift) setup & tables
│   └── network/         # Dio client & API helpers (for sync)
├── app/
│   ├── app.dart
│   ├── view/            # App root widget (MaterialApp.router)
│   ├── di/              # get_it (dependency, datasource, repository injection)
│   ├── router/          # auto_route (AppRouter & route_names)
│   ├── style/           # ColorPalette, AppSpacing, AppCornerRadius, AppTextTheme, AppTheme
│   └── widgets/         # Shared reusable widgets
└── features/
    └── <feature_name>/
        ├── <feature_name>.dart
        ├── domain/
        │   ├── domain.dart
        │   ├── models/
        │   ├── enum/
        │   └── repository/      # Abstract repository contracts
        ├── data/
        │   ├── data.dart
        │   ├── dto/
        │   ├── datasource/
        │   │   ├── local/
        │   │   └── remote/
        │   ├── mapper/
        │   └── repo_impl/       # Repository implementations
        └── presentation/
            ├── presentation.dart
            ├── bloc/
            ├── page/
            └── widgets/
```

### Aturan Akses Layer
- **Wajib Menggunakan Repository**: `Bloc` / `Cubit` **dilarang keras** memanggil `LocalDataSource` atau `RemoteDataSource` secara langsung.
- Alur data wajib: `Bloc/Cubit -> Repository (Domain) -> RepositoryImpl (Data) -> Local/Remote DataSource`.
- Gunakan **barrel files** (`*.dart`) di setiap layer/fitur agar import tetap bersih.

---

## 4. Konvensi BLoC, State & Model (`freezed`)

- **Model & DTO**:
  - Gunakan `@freezed` dan `@JsonSerializable()`.
  - Properti **non-nullable by default** (`required`). Hanya jadikan nullable (`?`) jika memang terbukti bisa bernilai `null` pada skema DB atau payload API.
  - Properti bertipe `List` wajib non-nullable dengan default `@Default([])`.
- **State BLoC**:
  - Gunakan `@freezed` dengan `factory <Name>State.initial(...)`.
  - Jika halaman menerima argumen navigasi, sediakan `factory <Name>State.fromArgs(...)` atau mapper terpusat agar konstruktor BLoC tidak dibanjiri parameter terpisah.
  - Untuk state yang mengelola pemuatan data / multi-segmen, gunakan enum status global `ViewStatus` (`initial`, `loading`, `success`, `empty`, `failure`) — hindari boolean flag berlapis.
- **Formatting `emit`**:
  - Setiap pemanggilan `emit(...)` dan `state.copyWith(...)` wajib menggunakan **trailing comma** di setiap argumen agar terformat vertikal dan mudah dibaca.

---

## 5. Aturan UI & Clean Code Dart

- **Zero Hardcoded Styles**:
  - Dilarang menulis warna langsung (`Color(0xFF...)` atau `Colors.xyz`). Gunakan token statis di `ColorPalette`. Jika butuh warna baru, definisikan dulu di `ColorPalette`.
  - Gunakan token dari `AppSpacing`, `AppCornerRadius`, dan `context.appTextTheme` (hindari angka magic untuk padding/radius/font).
- **Spacing & Padding**:
  - Gunakan parameter bawaan `spacing` pada `Column` dan `Row` daripada menyisipkan `SizedBox` spacer manual di antara child.
  - Untuk list dinamis, gunakan `ListView.separated`.
  - Hindari `EdgeInsets.fromLTRB(...)`; gunakan `const EdgeInsets.all(...).copyWith(...)` atau `const EdgeInsets.symmetric(...).copyWith(...)`.
  - Gunakan `SizedBox.square(dimension: ...)` untuk dimensi persegi.
  - Tidak menggunakan extension `ScreenUtil` (`.w`, `.h`, `.sp`).
- **Preferensi `DecoratedBox`**:
  - Gunakan `DecoratedBox` + `Padding` + `SizedBox` daripada `Container` jika hanya membutuhkan dekorasi, jarak dalam, atau ukuran tetap.
- **Class-Based Widgets (Dilarang `Widget _buildX()`)**:
  - Seluruh widget reusable maupun dekomposisi seksi pada kartu/halaman (seperti header, baris konten, chips, footer) wajib dibuat sebagai kelas `StatelessWidget` / `StatefulWidget` privat tersendiri (`_NamaWidget`) di file yang sama atau di folder `widgets/`.
  - Gunakan `const` constructor dan `final` untuk seluruh field dan parameter.
- **Alur Kontrol *Single-`if` Eliminate* (Guard Clause Berjenjang)**:
  - Cek setiap kondisi gagal/eliminasi satu per satu secara berjenjang menggunakan `if (...) return;` / `continue;` / `throw`, tanpa `else` bersarang atau kondisi `&&`/`||` bertumpuk.

---

## 6. Standar Offline-First & Sync Contract

Setiap entitas data persisten pada aplikasi Kasbit wajib menyiapkan kolom dasar berikut agar sinkronisasi ke Home Server API berjalan mulus:
- `id`: `String` (UUID v4, dibuat di client).
- `createdAt`: `DateTime` (UTC).
- `updatedAt`: `DateTime` (UTC).
- `deletedAt`: `DateTime?` (soft delete).
- `syncStatus`: `SyncStatus` (`pending`, `synced`, `conflict`).

---

## 7. Commands Penting

| Aksi | Command |
| :--- | :--- |
| Install dependencies | `fvm flutter pub get` |
| Code generation | `fvm dart run build_runner build --delete-conflicting-outputs` |
| Static analysis | `fvm flutter analyze` |
| Run tests | `fvm flutter test` |
| Run development | `fvm flutter run --flavor development -t lib/main_development.dart` |
| Run staging | `fvm flutter run --flavor staging -t lib/main_staging.dart` |
| Run production | `fvm flutter run --flavor production -t lib/main_production.dart` |

---

## 8. Konvensi Commit Message

Seluruh commit pada project ini mengikuti gaya standar commit **Abiyyu** (`tfa_mobile` & `mobile-apps`):

- **Format**: `<type>: <deskripsi singkat>` (**tanpa scope** `(...)`, single-line).
- **Commit Bertahap per Module**: Commit dilakukan secara bertahap dan terpisah sesuai module/layer (misalnya dependencies, core, style/theme, router, fitur, l10n, dan app/test) — hindari menggabungkan perubahan lintas banyak module dalam satu commit besar.
- **Bahasa & Gaya**: Bahasa Inggris, **lowercase** di awal deskripsi setelah `: `, menggunakan kata kerja **imperatif** yang singkat dan jelas (`add`, `create`, `implement`, `use`, `update`, `change`, `remove`, `rename`, `tidy up`).
- **Types**:
  - `feat:` — fitur, widget, halaman, service, atau komponen baru (contoh: `feat: create segmented widget`)
  - `refactor:` — penyesuaian kode/UI, pemindahan file, update state/skema/model, pembersihan kode (contoh: `refactor: tidy up code`)
  - `fix:` — perbaikan bug, overflow, logic, atau error (contoh: `fix: widget overflow`)
  - `chore:` — penambahan/upgrade library, konfigurasi env, atau tooling (contoh: `chore: add fl_chart library`)
  - `docs:` — dokumentasi, README, atau changelog (contoh: `docs: update changelog`)
  - `style:` — penyesuaian formatting/style
