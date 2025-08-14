import 'package:flutter/material.dart';

import '../../../core/utils/utils.dart';
import '../models/models.dart';

class JournalProvider extends ChangeNotifier {
  bool isLoading = false;
  List<JournalEntry> allJournalEntries = [];
  List<JournalEntry> journalEntries = [];

  Future<void> loadJournalEntries() async {
    try {
      final box = HiveInstance.getBox<JournalEntry>(
        HiveBoxName.journalEntryBox,
      );
      allJournalEntries = box?.values.toList() ?? [];
      await Future.delayed(const Duration(microseconds: 100));
    } catch (e, stackTrace) {
      debugPrint("Error loading journal entries: $e\n$stackTrace");
      allJournalEntries = [];
    } finally {
      journalEntries = allJournalEntries;
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addJournalEntry(JournalEntry entry) async {
    try {
      final box = HiveInstance.getBox<JournalEntry>(
        HiveBoxName.journalEntryBox,
      );
      if (box != null) {
        await box.add(entry);
        await loadJournalEntries();
      } else {
        throw Exception("Journal box not found");
      }
    } catch (e, stackTrace) {
      debugPrint("Error adding journal entry: $e\n$stackTrace");
      rethrow;
    }
  }

  Future<void> updateJournalEntry(JournalEntry entry) async {
    try {
      final box = HiveInstance.getBox<JournalEntry>(
        HiveBoxName.journalEntryBox,
      );
      if (box != null) {
        int index = allJournalEntries.indexWhere((e) => e.id == entry.id);
        if (index >= 0 && index < box.length) {
          await box.putAt(index, entry);
          await loadJournalEntries();
        } else {
          throw RangeError("Invalid journal entry index: $index");
        }
      } else {
        throw Exception("Journal box not found");
      }
    } catch (e, stackTrace) {
      debugPrint("Error updating journal entry: $e\n$stackTrace");
      rethrow;
    }
  }

  Future<void> deleteJournalEntry(String id) async {
    try {
      final box = HiveInstance.getBox<JournalEntry>(
        HiveBoxName.journalEntryBox,
      );
      if (box != null) {
        int index = allJournalEntries.indexWhere((e) => e.id == id);
        if (index >= 0 && index < box.length) {
          await box.deleteAt(index);
          await loadJournalEntries();
        } else {
          throw RangeError("Invalid journal entry index: $index");
        }
      } else {
        throw Exception("Journal box not found");
      }
    } catch (e, stackTrace) {
      debugPrint("Error deleting journal entry: $e\n$stackTrace");
      rethrow;
    }
  }
}
