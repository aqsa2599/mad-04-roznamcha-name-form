import 'package:material_ui/material_ui.dart';

import 'app_flow.dart';

void main() {
  runApp(const RoznamchaApp());
}

class RoznamchaApp extends StatelessWidget {
  const RoznamchaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Roznamcha',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0F766E)),
      ),
      home: const AppFlow(),
    );
  }
}
