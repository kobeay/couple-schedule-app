import 'package:couple_schedule_app/app/theme/app_colors.dart';
import 'package:couple_schedule_app/features/auth/presentation/pages/login_page.dart';
import 'package:couple_schedule_app/features/auth/presentation/providers/logout_notifier.dart';
import 'package:couple_schedule_app/features/my/presentation/providers/delete_user_notifier.dart';
import 'package:couple_schedule_app/features/my/presentation/widgets/setting_row.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class AppSettingsPage extends ConsumerStatefulWidget {
  const AppSettingsPage({super.key});

  @override
  ConsumerState<AppSettingsPage> createState() => _AppSettingsPageState();
}

class _AppSettingsPageState extends ConsumerState<AppSettingsPage> {
  String? _appVersion;

  @override
  void initState() {
    super.initState();

    _loadAppVersion();
  }

  Future<void> _loadAppVersion() async {
    final packageInfo = await PackageInfo.fromPlatform();

    if (!mounted) return;

    setState(() {
      _appVersion = packageInfo.version;
    });
  }

  Future<void> _openPrivacyPolicy() async {
    final uri = Uri.parse('https://kobeay.github.io/dayring/privacy.html');

    final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);

    if (!mounted) return;

    if (!launched) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('개인정보 처리방침을 열지 못했어요')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    final logoutState = ref.watch(logoutNotifier);

    final deleteUserState = ref.watch(deleteUserNotifier);

    final isAccountProcessing =
        logoutState.isLoading || deleteUserState.isLoading;

    return Scaffold(
      appBar: AppBar(
        title: const Text('앱 설정'),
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
          padding: const EdgeInsets.fromLTRB(20, 32, 20, 24),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text('계정', style: textTheme.bodyMedium),
                const SizedBox(height: 8),
                Card(
                  child: Column(
                    children: [
                      SettingRow(
                        title: '로그아웃',
                        onTap: isAccountProcessing
                            ? null
                            : () async {
                                final confirmed = await showDialog<bool>(
                                  context: context,
                                  builder: (dialogContext) => AlertDialog(
                                    title: const Text('로그아웃을 진행할까요?'),
                                    content: Text(
                                      '현재 계정에서 로그아웃하고\n로그인 화면으로 이동해요',
                                      style: textTheme.bodyMedium?.copyWith(
                                        color: AppColors.textSecondary,
                                        height: 1.5,
                                      ),
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () =>
                                            Navigator.pop(dialogContext, false),
                                        style: TextButton.styleFrom(
                                          foregroundColor:
                                              AppColors.textSecondary,
                                        ),
                                        child: const Text('취소'),
                                      ),
                                      TextButton(
                                        onPressed: () =>
                                            Navigator.pop(dialogContext, true),
                                        style: TextButton.styleFrom(
                                          foregroundColor:
                                              AppColors.destructive,
                                        ),
                                        child: const Text('로그아웃'),
                                      ),
                                    ],
                                  ),
                                );

                                if (confirmed != true || !mounted) return;

                                await ref
                                    .read(logoutNotifier.notifier)
                                    .logout();

                                final result = ref.read(logoutNotifier);

                                if (!context.mounted) return;

                                if (result.hasError) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('로그아웃에 실패했어요'),
                                    ),
                                  );

                                  return;
                                }

                                Navigator.pushAndRemoveUntil(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const LoginPage(),
                                  ),
                                  (route) => false,
                                );
                              },
                      ),
                      Divider(height: 1, thickness: 1),
                      SettingRow(
                        title: '회원탈퇴',
                        onTap: isAccountProcessing
                            ? null
                            : () async {
                                final confirmed = await showDialog<bool>(
                                  context: context,
                                  builder: (dialogContext) => AlertDialog(
                                    title: const Text('정말 탈퇴하시겠어요?'),
                                    content: Text(
                                      '탈퇴하면 계정과 개인 일정, 함께 등록한 모든 일정이 삭제돼요.\n삭제된 정보는 복구할 수 없어요.',
                                      style: textTheme.bodyMedium?.copyWith(
                                        color: AppColors.textSecondary,
                                        height: 1.5,
                                      ),
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () =>
                                            Navigator.pop(dialogContext, false),
                                        style: TextButton.styleFrom(
                                          foregroundColor:
                                              AppColors.textSecondary,
                                        ),
                                        child: const Text('취소'),
                                      ),
                                      TextButton(
                                        onPressed: () =>
                                            Navigator.pop(dialogContext, true),
                                        style: TextButton.styleFrom(
                                          foregroundColor:
                                              AppColors.destructive,
                                        ),
                                        child: const Text('회원탈퇴'),
                                      ),
                                    ],
                                  ),
                                );

                                if (confirmed != true || !mounted) return;

                                await ref
                                    .read(deleteUserNotifier.notifier)
                                    .deleteUser();

                                if (!context.mounted) return;

                                final result = ref.read(deleteUserNotifier);

                                if (result.hasError) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text('회원탈퇴 실패했어요')),
                                  );

                                  return;
                                }

                                Navigator.pushAndRemoveUntil(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const LoginPage(),
                                  ),
                                  (route) => false,
                                );
                              },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                Text('앱 정보', style: textTheme.bodyMedium),
                const SizedBox(height: 8),
                Card(
                  child: Column(
                    children: [
                      SettingRow(
                        title: '앱 버전',
                        value: _appVersion,
                        showChevron: false,
                      ),
                      const Divider(height: 1, thickness: 1),
                      SettingRow(title: '개인정보 처리방침', onTap: _openPrivacyPolicy),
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
