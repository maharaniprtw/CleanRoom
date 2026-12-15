import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    as flutter_localizations;

import 'views/dashboard_screen.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CleanRoom',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2E8B72)),
        useMaterial3: true,
      ),
      localizationsDelegates: const [
        flutter_localizations.GlobalWidgetsLocalizations.delegate,
        flutter_localizations.GlobalMaterialLocalizations.delegate,
        flutter_localizations.GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('id'), Locale('en')],
      home: const DashboardScreen(),
    );
  }
}
