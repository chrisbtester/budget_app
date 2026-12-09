import 'package:flutter/material.dart';

import '../../core/utils/currency_formatter.dart';

class MoneyField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final bool required;
  const MoneyField(
      {super.key,
      required this.controller,
      required this.label,
      this.required = true});

  @override
  Widget build(BuildContext context) => TextFormField(
        controller: controller,
        decoration: InputDecoration(labelText: label, prefixText: r'$ '),
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        inputFormatters: [CurrencyInputFormatter()],
        validator: (v) {
          if ((v == null || v.isEmpty)) return required ? 'Required' : null;
          return parseCents(v) == null ? 'Invalid amount' : null;
        },
      );
}

/// Convenience for text fields that must be non-empty.
String? requiredValidator(String? v) =>
    (v == null || v.trim().isEmpty) ? 'Required' : null;

typedef FormSubmit = Future<void> Function();

/// Shows a dialog containing a validated form with Cancel/Save actions.
Future<void> showFormDialog({
  required BuildContext context,
  required String title,
  required List<Widget> Function(BuildContext) fields,
  required Future<void> Function() onSave,
  required GlobalKey<FormState> formKey,
}) =>
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: SizedBox(
          width: 400,
          child: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (final f in fields(ctx))
                    Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: f),
                ],
              ),
            ),
          ),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          FilledButton(
            onPressed: () async {
              if (!formKey.currentState!.validate()) return;
              await onSave();
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
