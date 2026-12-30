import 'package:couple_schedule_app/app/theme/app_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class NotificationPage extends ConsumerStatefulWidget {
  const NotificationPage({super.key});

  @override
  ConsumerState<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends ConsumerState<NotificationPage> {
  final bool _isNotificationEnabled = true;

  final List<_NotificationItem> _notifications = const [
    _NotificationItem(
      icon: Icons.notifications_rounded,
      title: '일정 시작 30분 전',
      content: '곧 영화 데이트가 시작돼요.',
      time: '방금',
      isRead: false,
    ),
    _NotificationItem(
      icon: Icons.person_rounded,
      title: '지우의 개인 일정',
      content: '필라테스 일정을 등록했어요.',
      time: '15분 전',
      isRead: false,
    ),
    _NotificationItem(
      icon: Icons.people_rounded,
      title: '우리 일정',
      content: '저녁 약속 시간을 변경했어요.',
      time: '1시간 전',
      isRead: false,
    ),
    _NotificationItem(
      icon: Icons.calendar_month_rounded,
      title: '오늘의 일정',
      content: '오늘은 일정이 3개 있어요.',
      time: '3시간 전',
      isRead: true,
    ),
    _NotificationItem(
      icon: Icons.people_rounded,
      title: '우리 일정',
      content: '주말 산책 일정을 삭제했어요.',
      time: '어제',
      isRead: true,
    ),
    _NotificationItem(
      icon: Icons.favorite_rounded,
      title: '커플 연결',
      content: '지우님과 커플이 되었어요.',
      time: '3일 전',
      isRead: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('알림'),
        centerTitle: false,
        titleSpacing: 0,
        leading: IconButton(
          onPressed: () => Navigator.maybePop(context),
          icon: const Icon(CupertinoIcons.chevron_left),
          color: AppColors.textIcon,
        ),
      ),
      body: SafeArea(
        child: _isNotificationEnabled && _notifications.isNotEmpty
            ? _buildNotificationList()
            : Padding(
                padding: const EdgeInsets.fromLTRB(20, 32, 20, 24),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (!_isNotificationEnabled) ...[
                        Card(
                          margin: EdgeInsets.zero,
                          child: Padding(
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                const Icon(
                                  CupertinoIcons.bell_slash,
                                  size: 40,
                                  color: AppColors.textTertiary,
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  '알림이 꺼져 있어요',
                                  style: textTheme.titleMedium,
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  '알림을 켜고 새로운 소식을 받아보세요',
                                  textAlign: TextAlign.center,
                                  style: textTheme.bodyMedium?.copyWith(
                                    color: AppColors.textSecondary,
                                    height: 1.5,
                                  ),
                                ),
                                const SizedBox(height: 24),
                                FilledButton(
                                  onPressed: () {},
                                  child: const Text('알림 설정으로 이동'),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ] else ...[
                        Card(
                          margin: EdgeInsets.zero,
                          child: Padding(
                            padding: const EdgeInsets.all(24),
                            child: Column(
                              children: [
                                const Icon(
                                  CupertinoIcons.bell,
                                  size: 40,
                                  color: AppColors.textTertiary,
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  '아직 받은 알림이 없어요',
                                  style: textTheme.titleMedium,
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          '알림은 14일이 지나면 자동으로 삭제돼요',
                          textAlign: TextAlign.center,
                          style: textTheme.bodySmall?.copyWith(
                            color: AppColors.textTertiary,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
      ),
    );
  }

  Widget _buildNotificationItem(_NotificationItem notification) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      color: notification.isRead
          ? AppColors.background
          : AppColors.notificationUnreadBackground,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.notificationIconBackground,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              notification.icon,
              size: 20,
              color: AppColors.brandPink,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        notification.title,
                        style: textTheme.titleLarge,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      notification.time,
                      style: textTheme.bodySmall?.copyWith(
                        color: AppColors.textTertiary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  notification.content,
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondary,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationList() {
    final textTheme = Theme.of(context).textTheme;

    return ListView(
      padding: const EdgeInsets.only(top: 8, bottom: 24),
      children: [
        for (final notification in _notifications)
          _buildNotificationItem(notification),
        const SizedBox(height: 20),
        Text(
          '최근 14일간의 알림 내역이 표시돼요.',
          textAlign: TextAlign.center,
          style: textTheme.bodySmall?.copyWith(color: AppColors.textTertiary),
        ),
      ],
    );
  }
}

class _NotificationItem {
  final IconData icon;
  final String title;
  final String content;
  final String time;
  final bool isRead;

  const _NotificationItem({
    required this.icon,
    required this.title,
    required this.content,
    required this.time,
    required this.isRead,
  });
}
