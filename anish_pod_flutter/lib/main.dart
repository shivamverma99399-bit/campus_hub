import 'dart:async';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'client.dart';
import 'screens/main_shell.dart';
import 'services/campus_hub_api.dart';
import 'state/campus_hub_state.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const CampusHubApp(enableServerSync: true));
}

class CampusHubApp extends StatefulWidget {
  const CampusHubApp({
    super.key,
    this.state,
    this.enableServerSync = false,
  });

  final CampusHubState? state;
  final bool enableServerSync;

  @override
  State<CampusHubApp> createState() => _CampusHubAppState();
}

class _CampusHubAppState extends State<CampusHubApp> {
  late final CampusHubState _state =
      widget.state ??
      CampusHubState(
        api: widget.enableServerSync ? ServerpodCampusHubApi(client) : null,
      );

  @override
  void initState() {
    super.initState();
    if (widget.enableServerSync) {
      unawaited(_state.initialize());
    }
  }

  @override
  void dispose() {
    if (widget.state == null) {
      _state.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CampusHub',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: MainShell(
        state: _state,
        enableAuthSync: widget.enableServerSync,
      ),
    );
  }
}
