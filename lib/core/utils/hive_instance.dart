import 'dart:async';
import 'dart:io';
import 'dart:ui';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../feature/journal/models/models.dart';

enum HiveBoxName { journalEntryBox, appDataBox }

class HiveInstance {
  static const hiveRepoStoragePath = 'api';

  static final Map<HiveBoxName, Box?> _boxes = {};

  static final List<VoidCallback> _postAuthInitializers = [];

  /// Initializes Hive and opens required boxes
  static Future<void> initialize() async {
    Directory appDocDir = await getApplicationDocumentsDirectory();
    String hiveRepoPath = p.join(appDocDir.path, hiveRepoStoragePath);
    await Hive.initFlutter(hiveRepoPath);

    // Register adapters
    Hive.registerAdapter(JournalEntryAdapter());

    _boxes[HiveBoxName.journalEntryBox] = await Hive.openBox<JournalEntry>(
      'JournalEntryBox',
    );
    _boxes[HiveBoxName.appDataBox] = await Hive.openBox('AppDataBox');
  }

  static Box<T>? getBox<T>(HiveBoxName name) => _boxes[name] as Box<T>?;

  static Future<void> clearAll() async {
    for (final box in _boxes.values) {
      await box?.clear();
    }
  }

  static void registerPostAuthInitializers(VoidCallback func) {
    _postAuthInitializers.add(func);
  }

  static void executeInitializers() {
    Timer(const Duration(milliseconds: 120), () {
      for (var init in _postAuthInitializers) {
        init();
      }
    });
  }
}
