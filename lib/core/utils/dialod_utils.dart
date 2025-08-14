import 'package:flutter/material.dart';
import 'package:journal_mate/core/styles/styles.dart';

class DialodUtils {
  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason>
  snackBarMessage(BuildContext context, String message) {
    final colorScheme = Theme.of(context).colorScheme;
    return ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: colorScheme.surfaceContainerHighest,
        content: Text(
          message,
          style: FontStyleSet(18, colorScheme.onSurface).regular,
          textAlign: TextAlign.center,
        ),
        duration: const Duration(seconds: 2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
      ),
    );
  }

  static Future<bool> showConfirmationDialog(
    BuildContext context, {
    required String title,
    required String content,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    final textStyle = FontStyleSet(16, colorScheme.onSurface).regular;
    return showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          title,
          style: FontStyleSet(20, colorScheme.onSurface).semiBold,
        ),
        content: Text(content, style: textStyle),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text("Cancel", style: textStyle),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text("Delete", style: textStyle),
          ),
        ],
      ),
    ).then((value) => value ?? false);
  }
}
