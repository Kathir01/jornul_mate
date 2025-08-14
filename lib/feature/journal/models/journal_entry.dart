// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:hive/hive.dart';

part 'journal_entry.g.dart';

@HiveType(typeId: 0)
class JournalEntry extends HiveObject {
  @HiveField(0)
  final String id;
  @HiveField(1)
  String title;

  @HiveField(2)
  String content;

  @HiveField(3)
  String date;

  @HiveField(4, defaultValue: null)
  String? imagePath;

  @HiveField(5, defaultValue: false)
  bool isSynced;

  JournalEntry({
    required this.id,
    required this.title,
    required this.content,
    required this.date,
    this.imagePath,
    this.isSynced = false,
  });

  JournalEntry copyWith({
    String? id,
    String? title,
    String? content,
    String? date,
    String? imagePath,
    bool? isSynced,
  }) {
    return JournalEntry(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      date: date ?? this.date,
      imagePath: imagePath ?? this.imagePath,
      isSynced: isSynced ?? this.isSynced,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'title': title,
      'content': content,
      'date': date,
      'imagePath': imagePath,
      'isSynced': isSynced,
    };
  }

  factory JournalEntry.fromMap(Map<String, dynamic> map) {
    return JournalEntry(
      id: map['id'] as String,
      title: map['title'] as String,
      content: map['content'] as String,
      date: map['date'] as String,
      imagePath: map['imagePath'] != null ? map['imagePath'] as String : null,
      isSynced: map['isSynced'] as bool,
    );
  }

  String toJson() => json.encode(toMap());

  factory JournalEntry.fromJson(String source) =>
      JournalEntry.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'JournalEntry(id: $id, title: $title, content: $content, date: $date, imagePath: $imagePath, isSynced: $isSynced)';
  }

  @override
  bool operator ==(covariant JournalEntry other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.title == title &&
        other.content == content &&
        other.date == date &&
        other.imagePath == imagePath &&
        other.isSynced == isSynced;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        title.hashCode ^
        content.hashCode ^
        date.hashCode ^
        imagePath.hashCode ^
        isSynced.hashCode;
  }
}
