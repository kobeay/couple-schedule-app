import 'package:couple_schedule_app/app/theme/app_colors.dart';
import 'package:couple_schedule_app/features/my/presentation/widgets/setting_row.dart';
import 'package:couple_schedule_app/features/notification/presentation/pages/schedule_reminder_settings_page.dart';
import 'package:couple_schedule_app/features/schedule/presentation/widgets/custom_time_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class NotificationSettingsPage extends ConsumerStatefulWidget {
  const NotificationSettingsPage({super.key});

  @override
  ConsumerState<NotificationSettingsPage> createState() =>
      _NotificationSettingsPageState();
}

class _NotificationSettingsPageState
    extends ConsumerState<NotificationSettingsPage> {
  bool _isNotificationEnabled = true;
  bool _isPartnerScheduleEnabled = true;
  bool _isSharedScheduleEnabled = true;
  bool _isScheduleReminderEnabled = true;
  bool _isTodayScheduleEnabled = true;

  TimeOfDay _todayScheduleTime = const TimeOfDay(hour: 7, minute: 0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('알림 설정'),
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
                  child: _buildNotificationSettingRow(
                    title: '전체 알림',
                    subtitle: '데이링의 새로운 소식을 받아보세요.',
                    value: _isNotificationEnabled,
                    onChanged: (value) {
                      setState(() {
                        _isNotificationEnabled = value;
                      });
                    },
                  ),
                ),

                const SizedBox(height: 16),

                Card(
                  margin: EdgeInsets.zero,
                  child: Column(
                    children: [
                      _buildNotificationSettingRow(
                        title: '상대방 개인 일정',
                        subtitle: '상대방의 공유 일정이 변경되면 알려드려요.',
                        value: _isPartnerScheduleEnabled,
                        enabled: _isNotificationEnabled,
                        onChanged: (value) {
                          setState(() {
                            _isPartnerScheduleEnabled = value;
                          });
                        },
                      ),
                      const Divider(height: 1, thickness: 1),
                      _buildNotificationSettingRow(
                        title: '우리 일정',
                        subtitle: '함께하는 일정이 변경되면 알려드려요.',
                        value: _isSharedScheduleEnabled,
                        enabled: _isNotificationEnabled,
                        onChanged: (value) {
                          setState(() {
                            _isSharedScheduleEnabled = value;
                          });
                        },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                Card(
                  margin: EdgeInsets.zero,
                  child: Column(
                    children: [
                      _buildNotificationSettingRow(
                        title: '일정 시작 전 알림',
                        subtitle: '일정 시작 전 미리 알려드려요.',
                        value: _isScheduleReminderEnabled,
                        enabled: _isNotificationEnabled,
                        onChanged: (value) {
                          setState(() {
                            _isScheduleReminderEnabled = value;
                          });
                        },
                      ),
                      const Divider(height: 1, thickness: 1),

                      SettingRow(
                        title: '미리 알림',
                        value: '30분 전',
                        enabled:
                            _isNotificationEnabled &&
                            _isScheduleReminderEnabled,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const ScheduleReminderSettingsPage(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                Card(
                  margin: EdgeInsets.zero,
                  child: Column(
                    children: [
                      _buildNotificationSettingRow(
                        title: '오늘의 일정',
                        subtitle: '오늘 예정된 일정을 알려드려요.',
                        value: _isTodayScheduleEnabled,
                        enabled: _isNotificationEnabled,
                        onChanged: (value) {
                          setState(() {
                            _isTodayScheduleEnabled = value;
                          });
                        },
                      ),
                      const Divider(height: 1, thickness: 1),

                      SettingRow(
                        title: '매일 알림 시간',
                        value: '오전 7:00',
                        enabled:
                            _isNotificationEnabled && _isTodayScheduleEnabled,
                        onTap: () async {
                          final pickedTime = await showCustomTimePicker(
                            context: context,
                            initialTime: _todayScheduleTime,
                          );

                          if (!mounted) return;

                          if (pickedTime != null) {
                            setState(() {
                              _todayScheduleTime = pickedTime;
                            });
                          }
                        },
                      ),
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

  Widget _buildNotificationSettingRow({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
    bool enabled = true,
  }) {
    final textTheme = Theme.of(context).textTheme;

    return InkWell(
      onTap: enabled ? () => onChanged(!value) : null,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: textTheme.bodyLarge?.copyWith(
                      color: enabled
                          ? AppColors.textPrimary
                          : AppColors.textDisabled,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: textTheme.bodySmall?.copyWith(
                      fontSize: 12,
                      color: enabled
                          ? AppColors.textSecondary
                          : AppColors.textDisabled,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Transform.scale(
              scale: 0.85,
              child: Switch(
                value: enabled && value,
                onChanged: enabled ? onChanged : null,
                activeTrackColor: AppColors.primary,
                activeThumbColor: AppColors.surface,
                inactiveTrackColor: AppColors.switchInactive,
                inactiveThumbColor: AppColors.surface,
                trackOutlineColor: const WidgetStatePropertyAll(
                  Colors.transparent,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
