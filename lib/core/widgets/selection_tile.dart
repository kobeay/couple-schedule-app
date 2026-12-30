import 'package:couple_schedule_app/app/theme/app_colors.dart';
import 'package:flutter/material.dart';

class SelectionTile extends StatelessWidget {
  final String title;
  final bool selected;
  final VoidCallback onTap;

  const SelectionTile({
    super.key,
    required this.title,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return ListTile(
      leading: Icon(
        selected
            ? Icons.radio_button_checked_rounded
            : Icons.radio_button_unchecked_rounded,
        color: selected ? colorScheme.primary : AppColors.textTertiary,
      ),
      title: Text(
        title,
        style: selected ? textTheme.titleMedium : textTheme.bodyLarge,
      ),
      onTap: onTap,
    );
  }
}
