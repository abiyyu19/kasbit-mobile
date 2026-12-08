---
name: new-feature
description: Generates a standardized Clean Architecture feature module in lib/features/<feature_name>/ following Kasbit AGENTS.md (TFA Mobile structure + ERS Clean Architecture rules). Use when the user asks to create or scaffold a new feature/module in kasbit/mobile.
---

# New Feature Template Generator (Kasbit Mobile)

Gunakan skill ini setiap kali user meminta pembuatan fitur atau modul baru di `lib/features/<feature_name>/`.

## 1. Struktur Folder yang Wajib Dibuat

Untuk fitur bernama `<feature_name>` (`snake_case`, Bahasa Inggris), buat struktur berikut di `lib/features/<feature_name>/`:

```text
lib/features/<feature_name>/
├── <feature_name>.dart
├── domain/
│   ├── domain.dart
│   ├── enum/
│   │   └── enum.dart
│   ├── models/
│   │   └── models.dart
│   └── repository/
│       └── <feature_name>_repository.dart
├── data/
│   ├── data.dart
│   ├── dto/
│   │   └── dto.dart
│   ├── datasource/
│   │   ├── datasource.dart
│   │   ├── local/
│   │   │   └── <feature_name>_local_datasource.dart
│   │   └── remote/
│   │       └── <feature_name>_remote_datasource.dart
│   ├── mapper/
│   │   └── mapper.dart
│   └── repo_impl/
│       └── <feature_name>_repository_impl.dart
└── presentation/
    ├── presentation.dart
    ├── bloc/
    │   └── bloc.dart
    ├── page/
    │   └── <feature_name>_page.dart
    └── widgets/
        └── widgets.dart
```

## 2. Template Barrel Files

- `<feature_name>.dart`:
  ```dart
  export 'data/data.dart';
  export 'domain/domain.dart';
  export 'presentation/presentation.dart';
  ```
- `domain/domain.dart`:
  ```dart
  export 'enum/enum.dart';
  export 'models/models.dart';
  export 'repository/<feature_name>_repository.dart';
  ```
- `data/data.dart`:
  ```dart
  export 'datasource/datasource.dart';
  export 'dto/dto.dart';
  export 'mapper/mapper.dart';
  export 'repo_impl/<feature_name>_repository_impl.dart';
  ```
- `presentation/presentation.dart`:
  ```dart
  export 'bloc/bloc.dart';
  export 'page/<feature_name>_page.dart';
  export 'widgets/widgets.dart';
  ```

## 3. Aturan Wajib pada Setiap File

1. **Repository Contract (`domain/repository/`)**:
   - Gunakan `Future<Result<T>>` dari `package:kasbit/core/core.dart`.
   - `Bloc`/`Cubit` hanya boleh memanggil interface `Repository`, dilarang menyentuh `DataSource` secara langsung.
2. **Model & DTO (`@freezed`)**:
   - Properti non-nullable by default (`required`).
   - List wajib non-nullable dengan `@Default([])`.
   - Untuk entitas persisten offline-first, sertakan `id` (UUID), `createdAt`, `updatedAt`, `deletedAt`, dan `syncStatus`.
3. **State BLoC (`@freezed`)**:
   - Wajib memiliki `factory <Name>State.initial(...)`.
   - Gunakan `ViewStatus` dari `package:kasbit/core/core.dart`.
   - Gunakan trailing comma pada setiap argumen `emit(...)` dan `state.copyWith(...)`.
4. **UI (`presentation/page/` & `widgets/`)**:
   - Wajib pakai token `ColorPalette`, `AppSpacing`, `AppCornerRadius`, `AppFontSize`.
   - Gunakan `Column(spacing: ...)` / `Row(spacing: ...)`, `DecoratedBox` + `Padding` + `SizedBox.square`, dan hindari `EdgeInsets.fromLTRB`.
   - Dilarang membuat helper method `Widget _buildX()`; pisahkan semua komponen ke class `StatelessWidget`/`StatefulWidget` tersendiri.
   - Teks UI wajib melalui `context.l10n` (`app_id.arb`).

## 4. Verifikasi Akhir

Setelah selesai men-generate modul, wajib jalankan:
```bash
fvm dart run build_runner build --delete-conflicting-outputs
fvm flutter analyze
```
