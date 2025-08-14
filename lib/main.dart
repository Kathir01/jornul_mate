// ignore_for_file: avoid_print

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:journal_mate/core/utils/utils.dart';
import 'package:journal_mate/feature/journal/pages/journal_list_view.dart';
import 'package:provider/provider.dart';

import 'core/provider/app_data_provider.dart';
import 'core/styles/styles.dart';
import 'feature/journal/provider/journal_provider.dart';

void main() {
  runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();
      await HiveInstance.initialize();
      runApp(
        MultiProvider(
          providers: [
            ChangeNotifierProvider(create: (_) => JournalProvider()),
            ChangeNotifierProvider(create: (_) => AppDataProvider()),
          ],
          child: const MyApp(),
        ),
      );
    },
    (error, stack) {
      print('Caught error in zone: $error');
    },
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<AppDataProvider>(context);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme(context),
      darkTheme: AppTheme.darkTheme(context),
      themeMode: themeProvider.isDark ? ThemeMode.dark : ThemeMode.light,
      home: const JournalListView(),
    );
  }
}
