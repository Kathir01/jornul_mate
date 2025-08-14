import 'package:flutter/material.dart';

import '../../../core/styles/styles.dart';

class SearchBarWidget extends StatelessWidget {
  const SearchBarWidget({
    super.key,
    required this.onChanged,
    required this.controller,
  });
  final void Function(String)? onChanged;
  final TextEditingController controller;
  @override
  Widget build(BuildContext context) {
    final appColor = Theme.of(context).colorScheme;
    return SearchBar(
      controller: controller,
      hintText: "Search journal entries",
      hintStyle: WidgetStateProperty.all(
        FontStyleSet(16, appColor.onSurface).regular,
      ),
      shape: WidgetStateProperty.all(
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      backgroundColor: WidgetStateProperty.all(
        appColor.surfaceContainerHighest,
      ),

      onChanged: onChanged,
    );
  }
}
