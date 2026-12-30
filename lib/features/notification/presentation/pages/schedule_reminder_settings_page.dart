import 'package:couple_schedule_app/app/theme/app_colors.dart';
import 'package:couple_schedule_app/core/widgets/selection_tile.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ScheduleReminderSettingsPage extends ConsumerStatefulWidget {
  const ScheduleReminderSettingsPage({super.key});

  @override
  ConsumerState<ScheduleReminderSettingsPage> createState() =>
      _ScheduleReminderSettingsPageState();
}

class _ScheduleReminderSettingsPageState
    extends ConsumerState<ScheduleReminderSettingsPage> {
  final List<int> _reminderOptions = [5, 10, 30, 60, 120, 1440];

  int _selectedMinutes = 30;

  String _formatReminderLabel(int minutes) {
    if (minutes == 1440) {
      return '1일 전';
    } else if (minutes >= 60) {
      return '${minutes ~/ 60}시간 전';
    } else {
      return '$minutes분 전';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('알림 시점'),
        centerTitle: false,
        titleSpacing: 0,
        leading: IconButton(
          onPressed: () => Navigator.maybePop(context),
          icon: const Icon(CupertinoIcons.chevron_left),
          color: AppColors.textIcon,
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Card(
                  margin: EdgeInsets.zero,
                  child: Column(
                    children: [
                      for (final minutes in _reminderOptions) ...[
                        SelectionTile(
                          title: _formatReminderLabel(minutes),
                          selected: _selectedMinutes == minutes,
                          onTap: () {
                            setState(() {
                              _selectedMinutes = minutes;
                            });
                          },
                        ),
                        if (minutes != _reminderOptions.last)
                          const Divider(height: 1, indent: 56, endIndent: 10),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
