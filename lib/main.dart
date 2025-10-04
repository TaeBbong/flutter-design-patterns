import 'package:flutter/material.dart';
import 'pages/search_page.dart';

void main() {
  runApp(const _App());
}

class _App extends StatelessWidget {
  const _App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Stream Autocomplete (Observer Pattern)',
      theme: ThemeData(useMaterial3: true),
      home: const SearchPage(),
    );
  }
}
