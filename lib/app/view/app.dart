import 'package:kasbit/app/router/router.dart';
import 'package:kasbit/app/style/style.dart';
import 'package:kasbit/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

class KasbitApp extends StatefulWidget {
  const new({super.key});

  @override
  State<KasbitApp> createState() => _KasbitAppState();
}

class _KasbitAppState extends State<KasbitApp> {
  final _appRouter = AppRouter();

  @override
  void dispose() {
    _appRouter.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      locale: const Locale('id'),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: _appRouter.config(),
    );
  }
}
