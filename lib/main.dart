import 'package:flutter/material.dart';

import 'data/app_state.dart';
import 'screens/main_navigation.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const VirtualMuseumApp());
}

/// Root widget. Owns the single [AppState] instance and exposes it to the
/// whole tree via [AppStateScope].
class VirtualMuseumApp extends StatefulWidget {
  const VirtualMuseumApp({super.key});

  @override
  State<VirtualMuseumApp> createState() => _VirtualMuseumAppState();
}

class _VirtualMuseumAppState extends State<VirtualMuseumApp> {
  final AppState _appState = AppState();

  @override
  void dispose() {
    _appState.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppStateScope(
      notifier: _appState,
      child: MaterialApp(
        title: 'Virtual Museum',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: const MainNavigation(),
      ),
    );
  }
}
