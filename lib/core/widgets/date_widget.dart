import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:journal_mate/core/styles/journal_text_styles.dart';

class DateWidget extends StatefulWidget {
  const DateWidget({
    super.key,
    required this.controller,
    this.hintText = "Select Date",
    this.validator,
    this.onTap,
    this.onChanged,
  });
  final TextEditingController controller;
  final String? hintText;
  final String? Function(String?)? validator;
  final void Function()? onTap;
  final void Function(String)? onChanged;
  @override
  State<DateWidget> createState() => _DateWidgetState();
}

class _DateWidgetState extends State<DateWidget> {
  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return TextFormField(
      controller: widget.controller,
      validator: widget.validator,
      style: FontStyleSet(16, colorScheme.onSurface).regular,
      decoration: InputDecoration(
        filled: true,
        fillColor: colorScheme.surfaceContainerHighest,
        hintText: widget.hintText,
        hintStyle: FontStyleSet(
          16,
          colorScheme.onSurface.withValues(alpha: 0.6),
        ).regular,
        errorStyle: const TextStyle(height: 0.01),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.red, width: 1.5),
        ),
        contentPadding: const EdgeInsets.symmetric(
          vertical: 16,
          horizontal: 16,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colorScheme.outline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colorScheme.secondary, width: 1.5),
        ),

        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colorScheme.error, width: 1.5),
        ),
        border: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      readOnly: true,
      onTap: () async {
        DateTime? pickedDate = await showDatePicker(
          context: context,
          initialDate: widget.controller.text.isEmpty
              ? DateTime.now()
              : DateFormat('dd MMM yyyy').parse(widget.controller.text),
          firstDate: DateTime(1950),
          lastDate: DateTime(2100),
          currentDate: DateTime.now(),
          keyboardType: TextInputType.datetime,
          builder: (BuildContext context, Widget? child) {
            return Theme(
              data: ThemeData(
                splashColor: Colors.transparent,
                splashFactory: InkRipple.splashFactory,
                colorScheme: const ColorScheme.light().copyWith(
                  surfaceTint: Colors.transparent,
                  primary: colorScheme.primary,
                ),
              ),
              child: child!,
            );
          },
        );

        if (pickedDate != null) {
          String formattedDate = DateFormat('dd MMM yyyy').format(pickedDate);
          setState(() {
            widget.controller.text = formattedDate;
            widget.onChanged?.call(pickedDate.toIso8601String());
          });
        }
      },
    );
  }
}
