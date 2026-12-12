import 'package:material_ui/material_ui.dart';

import 'screens/home_screen.dart';
import 'screens/name_form_screen.dart';
import 'screens/welcome_screen.dart';

/// Step 2 of Roznamcha: the flow from the welcome screen to the home screen.

class AppFlow extends StatefulWidget {
  const AppFlow({super.key});

  @override
  State<AppFlow> createState() => _AppFlowState();
}

class _AppFlowState extends State<AppFlow> {
  bool _started = false;
  String? _name;

  @override
  Widget build(BuildContext context) {
    final name = _name;

    if (name != null) {
      return HomeScreen(name: name);
    }

    if (_started) {
      return NameFormScreen(
        onSubmit: (value) {
          // TODO 6 SOLVED
          setState(() {
            _name = value;
          });
        },
      );
    }

    return WelcomeScreen(
      onGetStarted: () {
        // TODO 2 SOLVED
        setState(() {
          _started = true;
        });
      },
    );
  }
}
