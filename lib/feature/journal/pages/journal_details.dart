import 'dart:io';

import 'package:flutter/material.dart';
import 'package:journal_mate/core/styles/journal_text_styles.dart';
import 'package:journal_mate/feature/journal/provider/journal_provider.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/utils/utils.dart';
import 'journal_update.dart';

class JournalDetails extends StatefulWidget {
  const JournalDetails({super.key, required this.id});
  final String id;

  @override
  State<JournalDetails> createState() => _JournalDetailsState();
}

class _JournalDetailsState extends State<JournalDetails> {
  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    final appColor = Theme.of(context).colorScheme;
    final width = MediaQuery.of(context).size.width;
    return Consumer<JournalProvider>(
      builder: (context, journalProvider, child) {
        if (isLoading) {
          return Center(
            child: CircularProgressIndicator(
              backgroundColor: appColor.onPrimary,
            ),
          );
        } else {
          int index = journalProvider.allJournalEntries.indexWhere(
            (e) => e.id == widget.id,
          );
          final journalEntry = journalProvider.allJournalEntries[index];
          return Scaffold(
            appBar: AppBar(
              leading: IconButton(
                icon: Icon(
                  Icons.arrow_back_ios_new_rounded,
                  color: appColor.onSurface,
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
              actions: [
                IconButton(
                  icon: Icon(Icons.edit, color: appColor.onSurface),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            JournalUpdate(id: journalEntry.id),
                      ),
                    );
                  },
                ),
                IconButton(
                  icon: Icon(Icons.delete, color: appColor.onSurface),
                  onPressed: () async {
                    setState(() {
                      isLoading = true;
                    });
                    final navigator = Navigator.of(context);
                    await journalProvider.deleteJournalEntry(journalEntry.id);
                    navigator.pop();
                  },
                ),
                IconButton(
                  icon: Icon(Icons.share, color: appColor.onSurface),
                  onPressed: () async {
                    final shareParams = ShareParams(
                      text: journalEntry.content.isEmpty
                          ? "Check out this journal entry!"
                          : journalEntry.content,
                      title: journalEntry.title,
                      subject: formatting.formattedDateTime(
                        journalEntry.date,
                        "dd MMM yyyy",
                      ),
                    );

                    ShareResult result = await SharePlus.instance.share(
                      shareParams,
                    );
                    if (result.status == ShareResultStatus.success) {
                      if (!context.mounted) return;
                      DialodUtils.snackBarMessage(
                        context,
                        'Shared successfully!',
                      );
                    } else {
                      if (!context.mounted) return;
                      DialodUtils.snackBarMessage(
                        context,
                        'Failed to share journal entry.',
                      );
                    }
                  },
                ),
              ],
            ),
            body: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 24,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      journalEntry.title,
                      style: FontStyleSet(22, appColor.onSurface).bold,
                    ),
                    Text(
                      formatting.formattedDateTime(
                        journalEntry.date,
                        "dd MMM yyyy",
                      ),
                      style: FontStyleSet(16, appColor.onSurface).regular,
                    ),
                    if (journalEntry.imagePath != null) ...[
                      SizedBox(height: 16),
                      Center(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.file(
                            File(journalEntry.imagePath!),
                            width: width * 0.4,
                            height: width * 0.4,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ],
                    SizedBox(height: 16),
                    SelectableText(
                      journalEntry.content,
                      style: FontStyleSet(16, appColor.onSurface).regular,
                      cursorColor: appColor.secondary.withValues(alpha: 0.8),
                      selectionColor: appColor.secondary,
                    ),
                  ],
                ),
              ),
            ),
          );
        }
      },
    );
  }
}
