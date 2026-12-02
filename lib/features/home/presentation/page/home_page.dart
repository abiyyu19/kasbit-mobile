import 'package:auto_route/auto_route.dart';
import 'package:kasbit/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

@RoutePage()
class HomePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.appTitle),
      ),
      body: const SizedBox.shrink(),
    );
  }
}
