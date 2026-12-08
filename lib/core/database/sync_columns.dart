import 'package:drift/drift.dart';
import 'package:kasbit/core/enums/sync_status.dart';

mixin SyncColumns on Table {
  TextColumn get id => text()();

  DateTimeColumn get createdAt => dateTime()();

  DateTimeColumn get updatedAt => dateTime()();

  DateTimeColumn get deletedAt => dateTime().nullable()();

  TextColumn get syncStatus => textEnum<SyncStatus>().withDefault(
    Constant(SyncStatus.pending.name),
  )();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
