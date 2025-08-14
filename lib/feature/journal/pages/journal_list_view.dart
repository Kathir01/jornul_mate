import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/provider/app_data_provider.dart';
import '../../../core/styles/styles.dart';
import '../../../core/utils/utils.dart';
import '../components/componets.dart';
import '../provider/journal_provider.dart';
import 'journal_details.dart';
import 'journal_update.dart';

class JournalListView extends StatefulWidget {
  const JournalListView({super.key});

  @override
  State<JournalListView> createState() => _JournalListViewState();
}

class _JournalListViewState extends State<JournalListView> {
  @override
  void initState() {
    setJornalList();
    super.initState();
  }

  Future<void> setJornalList() async {
    final provider = Provider.of<JournalProvider>(context, listen: false);
    setState(() {
      provider.isLoading = true;
    });
    await provider.loadJournalEntries();
  }

  TextEditingController searchController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final appColor = Theme.of(context).colorScheme;
    return Consumer2<JournalProvider, AppDataProvider>(
      builder: (context, journalProvider, appDataProvider, child) {
        return GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: Scaffold(
            appBar: AppBar(
              title: Text(
                'Journal Entries',
                style: FontStyleSet(20, appColor.onSurface).bold,
              ),
              actions: [
                IconButton(
                  icon: Icon(
                    appDataProvider.isOnline
                        ? Icons.cloud_done_outlined
                        : Icons.cloud_off_rounded,
                    color: appColor.onSurface,
                  ),
                  onPressed: () async {
                    appDataProvider.setOnlineStatus();
                    setState(() {});
                    if (appDataProvider.isOnline) {
                      int syncedCount = await syncUnsyncedEntries();
                      if (syncedCount > 0) {
                        if (context.mounted) {
                          DialodUtils.snackBarMessage(
                            context,
                            'Synced $syncedCount entries to cloud',
                          );
                        }
                      }
                    }
                  },
                ),
                IconButton(
                  icon: Icon(
                    Icons.wb_sunny,
                    color: appDataProvider.isDark
                        ? appColor.tertiary
                        : appColor.onSurface,
                  ),
                  onPressed: () {
                    appDataProvider.toggleTheme();
                    setState(() {});
                  },
                ),
              ],
            ),
            floatingActionButton: FloatingActionButton(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(32),
              ),
              onPressed: () {
                searchController.clear();
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const JournalUpdate(),
                  ),
                );
              },
              child: Icon(Icons.add, size: 30),
            ),
            body: journalProvider.isLoading
                ? Center(
                    child: CircularProgressIndicator(
                      backgroundColor: appColor.surface,
                    ),
                  )
                : Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      spacing: 16,
                      children: [
                        SearchBarWidget(
                          controller: searchController,
                          onChanged: (query) {
                            setState(() {
                              journalProvider.journalEntries = journalProvider
                                  .allJournalEntries
                                  .where((entry) {
                                    return entry.title.toLowerCase().contains(
                                      query.toLowerCase(),
                                    );
                                  })
                                  .toList();
                            });
                          },
                        ),
                        Expanded(
                          child: ListView.separated(
                            separatorBuilder: (context, index) =>
                                SizedBox(height: 16),
                            shrinkWrap: true,
                            itemCount: journalProvider.journalEntries.length,
                            itemBuilder: (context, index) {
                              final journal =
                                  journalProvider.journalEntries[index];
                              return Dismissible(
                                key: ValueKey(journal.id),
                                direction: DismissDirection.endToStart,
                                confirmDismiss: (direction) async {
                                  return await DialodUtils.showConfirmationDialog(
                                    context,
                                    title: "Delete Journal Entry",
                                    content:
                                        "Are you sure you want to delete this journal entry?",
                                  );
                                },
                                onDismissed: (direction) async {
                                  await journalProvider.deleteJournalEntry(
                                    journal.id,
                                  );
                                  if (context.mounted) {
                                    DialodUtils.snackBarMessage(
                                      context,
                                      "Journal entry deleted",
                                    );
                                  }
                                },
                                background: Container(
                                  alignment: Alignment.centerRight,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 20,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.red.withValues(alpha: 0.9),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: const Icon(
                                    Icons.delete,
                                    color: Colors.white,
                                    size: 28,
                                  ),
                                ),
                                child: InkWell(
                                  borderRadius: BorderRadius.circular(12),
                                  splashColor: appColor.primary.withValues(
                                    alpha: 0.2,
                                  ),
                                  onTap: () async {
                                    final navigator = Navigator.of(context);
                                    await Future.delayed(
                                      const Duration(milliseconds: 300),
                                    );
                                    searchController.clear();
                                    navigator.push(
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            JournalDetails(id: journal.id),
                                      ),
                                    );
                                  },
                                  child: Ink(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 12,
                                    ),
                                    decoration: BoxDecoration(
                                      color: appColor.surfaceContainerHighest,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            spacing: 4,
                                            children: [
                                              Text(
                                                journal.title,
                                                style: FontStyleSet(
                                                  18,
                                                  appColor.onSurface,
                                                ).semiBold,
                                              ),

                                              Text(
                                                formatting.formattedDateTime(
                                                  journal.date,
                                                  "dd MMM yyyy",
                                                ),
                                                style: FontStyleSet(
                                                  16,
                                                  appColor.onSurface.withValues(
                                                    alpha: 0.7,
                                                  ),
                                                ).regular,
                                              ),
                                            ],
                                          ),
                                        ),
                                        if (journal.imagePath != null) ...[
                                          const SizedBox(width: 12),
                                          ClipRRect(
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                            child: Image.file(
                                              File(journal.imagePath!),
                                              width: 60,
                                              height: 60,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
          ),
        );
      },
    );
  }

  Future<int> syncUnsyncedEntries() async {
    final provider = Provider.of<JournalProvider>(context, listen: false);
    final allJournalEntries = provider.allJournalEntries;
    final unsynced = allJournalEntries
        .where((entry) => !entry.isSynced)
        .toList();
    for (final entry in unsynced) {
      entry.isSynced = true;
      await entry.save();
    }
    provider.loadJournalEntries();
    return unsynced.length;
  }
}
