import 'dart:io';

import 'package:flutter/material.dart';
import 'package:journal_mate/core/styles/journal_text_styles.dart';
import 'package:journal_mate/core/utils/utils.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

import '../../../core/provider/app_data_provider.dart';
import '../../../core/widgets/widgets.dart';
import '../models/models.dart';
import '../provider/journal_provider.dart';

class JournalUpdate extends StatefulWidget {
  const JournalUpdate({super.key, this.id});
  final String? id;
  @override
  State<JournalUpdate> createState() => _JournalUpdateState();
}

class _JournalUpdateState extends State<JournalUpdate> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController titleController = TextEditingController();
  final TextEditingController contentController = TextEditingController();
  final TextEditingController dateController = TextEditingController();
  String date = DateTime.now().toString();
  String? imagePath;
  late bool isSynced;
  late String id;

  @override
  void initState() {
    setJouranal();
    super.initState();
  }

  void setJouranal() {
    final provider = Provider.of<JournalProvider>(context, listen: false);
    final appProvider = Provider.of<AppDataProvider>(context, listen: false);
    if (widget.id != null) {
      int index = provider.allJournalEntries.indexWhere(
        (e) => e.id == widget.id,
      );

      final journalEntry = provider.allJournalEntries[index];
      id = journalEntry.id;
      titleController.text = journalEntry.title;
      contentController.text = journalEntry.content;
      dateController.text = formatting.formattedDateTime(
        journalEntry.date,
        "dd MMM yyyy",
      );
      imagePath = journalEntry.imagePath;
      isSynced = journalEntry.isSynced;
    } else {
      id = Uuid().v4();
      dateController.text = formatting.formattedDateTime(date, "dd MMM yyyy");
      isSynced = appProvider.isOnline;
    }
    setState(() {});
  }

  @override
  void dispose() {
    titleController.dispose();
    contentController.dispose();
    dateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appColor = Theme.of(context).colorScheme;
    final width = MediaQuery.of(context).size.width;
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Form(
        key: _formKey,
        child: Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            titleSpacing: 0,
            leadingWidth: 40,
            leading: IconButton(
              icon: Icon(
                Icons.arrow_back_ios_new_rounded,
                color: appColor.onSurface,
              ),
              onPressed: () => Navigator.pop(context),
            ),
            title: Text(
              widget.id != null ? 'Edit Journal Entry' : 'Add Journal Entry',
              style: FontStyleSet(20, appColor.onSurface).semiBold,
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.save),
                onPressed: () async {
                  if (!_formKey.currentState!.validate()) return;
                  final navigator = Navigator.of(context);
                  final newEntry = JournalEntry(
                    id: id,
                    title: titleController.text,
                    content: contentController.text,
                    date: date,
                    imagePath: imagePath,
                    isSynced: isSynced,
                  );
                  final provider = Provider.of<JournalProvider>(
                    context,
                    listen: false,
                  );

                  if (widget.id != null) {
                    await provider.updateJournalEntry(newEntry);
                  } else {
                    await provider.addJournalEntry(newEntry);
                  }
                  provider.loadJournalEntries();
                  navigator.pop();
                },
              ),
            ],
          ),

          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Title",
                  style: FontStyleSet(16, appColor.onSurface).semiBold,
                ),
                SizedBox(height: 8),
                TextFieldWidget(
                  hintText: "Title",
                  controller: titleController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Title cannot be empty";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 16),
                Text(
                  "Content",
                  style: FontStyleSet(16, appColor.onSurface).semiBold,
                ),
                SizedBox(height: 8),
                TextFieldWidget(
                  hintText: "Content",
                  controller: contentController,
                  minLines: 5,
                  maxLines: 10,
                ),
                SizedBox(height: 16),
                Text(
                  "Date",
                  style: FontStyleSet(16, appColor.onSurface).semiBold,
                ),
                SizedBox(height: 8),
                DateWidget(
                  hintText: "Date",
                  controller: dateController,
                  onChanged: (value) {
                    setState(() {
                      date = value;
                    });
                  },
                ),
                SizedBox(height: 16),
                Row(
                  spacing: 16,
                  children: [
                    InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () async {
                        imagePath =
                            await AppImagePicker.pickAndSaveImageLocally();
                        setState(() {});
                      },
                      child: Ink(
                        padding: const EdgeInsets.all(16),
                        width: width * 0.4,
                        decoration: BoxDecoration(
                          color: appColor.surfaceContainerHighest,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.image, color: appColor.onSurface),
                            SizedBox(width: 8),
                            Text(
                              "Add Image",
                              style: FontStyleSet(
                                14,
                                appColor.onSurface,
                              ).regular,
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (imagePath != null)
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.file(
                          File(imagePath!),
                          width: 60,
                          height: 60,
                          fit: BoxFit.cover,
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
