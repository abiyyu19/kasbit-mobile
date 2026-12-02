import 'package:kasbit/app/app.dart';
import 'package:kasbit/bootstrap.dart';

Future<void> main() async {
  await bootstrap(() => const KasbitApp());
}
