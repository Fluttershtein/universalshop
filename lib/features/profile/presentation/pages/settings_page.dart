import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_locale.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../injection_container.dart';
import '../bloc/profile_bloc.dart';
import '../bloc/profile_event.dart';
import '../bloc/profile_state.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<ProfileBloc>()..add(const LoadProfileEvent()),
      child: const _SettingsView(),
    );
  }
}

class _SettingsView extends StatelessWidget {
  const _SettingsView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightBg,
      appBar: AppBar(
        backgroundColor: AppColors.lightBg,
        elevation: 0,
        leading: GestureDetector(
          onTap: () => context.pop(),
          child: Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.lightSurface,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: const Icon(
              Icons.arrow_back_ios_new,
              color: AppColors.textDark,
              size: 18,
            ),
          ),
        ),
        title: Text(
          AppStrings.settings,
          style: AppTextStyles.heading3.copyWith(
            color: AppColors.textDark,
          ),
        ),
        centerTitle: true,
      ),
      body: BlocBuilder<ProfileBloc, ProfileState>(
        builder: (context, state) {
          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Text(AppStrings.account, style: AppTextStyles.heading3),
              const SizedBox(height: 12),
              _buildAccountTile(context, state),
              const SizedBox(height: 24),
              Text(AppStrings.setting, style: AppTextStyles.heading3),
              const SizedBox(height: 12),

              // Notification
              _buildSettingItem(
                icon: Icons.notifications_outlined,
                title: AppStrings.notification,
                trailing: Transform.scale(
                  scale: 0.8,
                  child: Switch(
                    value: state.notificationsEnabled,
                    onChanged: (_) {
                      context
                          .read<ProfileBloc>()
                          .add(const ToggleNotificationEvent());
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            state.notificationsEnabled
                                ? 'Notifications disabled'
                                : 'Notifications enabled',
                          ),
                          backgroundColor: AppColors.primary,
                          duration: const Duration(seconds: 1),
                          behavior: SnackBarBehavior.floating,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      );
                    },
                    activeColor: AppColors.primary,
                  ),
                ),
                onTap: () {
                  context
                      .read<ProfileBloc>()
                      .add(const ToggleNotificationEvent());
                },
              ),
              const SizedBox(height: 12),

              // Language
              _buildSettingItem(
                icon: Icons.language_outlined,
                title: AppStrings.language,
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(state.language, style: AppTextStyles.bodyRegular),
                    const SizedBox(width: 8),
                    const Icon(Icons.arrow_forward_ios,
                        color: AppColors.textGrey, size: 16),
                  ],
                ),
                onTap: () {
                  final bloc = context.read<ProfileBloc>();
                  showDialog(
                    context: context,
                    builder: (dialogContext) => AlertDialog(
                      title: const Text('Choose Language'),
                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _languageTile(
                            context: context,
                            bloc: bloc,
                            language: 'English',
                            flag: '🇺🇸',
                            selected: state.language,
                          ),
                          _languageTile(
                            context: context,
                            bloc: bloc,
                            language: "O'zbek",
                            flag: '🇺🇿',
                            selected: state.language,
                          ),
                          _languageTile(
                            context: context,
                            bloc: bloc,
                            language: 'Русский',
                            flag: '🇷🇺',
                            selected: state.language,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 12),

              // Privacy
              _buildSettingItem(
                icon: Icons.privacy_tip_outlined,
                title: AppStrings.privacy,
                trailing: const Icon(Icons.arrow_forward_ios,
                    color: AppColors.textGrey, size: 16),
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: const Text('Privacy Policy'),
                      content: const SingleChildScrollView(
                        child: Text(
                          'Universal Shop Privacy Policy\n\n'
                              '• We do not sell your personal data.\n\n'
                              '• Your data is encrypted and secure.\n\n'
                              '• You can delete your account at any time.\n\n'
                              '• We use cookies only for app functionality.\n\n'
                              '• We comply with GDPR regulations.',
                        ),
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Close'),
                        ),
                      ],
                    ),
                  );
                },
              ),
              const SizedBox(height: 12),

              // Help Center
              _buildSettingItem(
                icon: Icons.headset_mic_outlined,
                title: AppStrings.helpCenter,
                trailing: const Icon(Icons.arrow_forward_ios,
                    color: AppColors.textGrey, size: 16),
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: const Text('Help Center'),
                      content: const Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.email, color: AppColors.primary),
                              SizedBox(width: 8),
                              Text('support@universalshop.com'),
                            ],
                          ),
                          SizedBox(height: 12),
                          Row(
                            children: [
                              Icon(Icons.phone, color: AppColors.primary),
                              SizedBox(width: 8),
                              Text('+998 90 123 45 67'),
                            ],
                          ),
                          SizedBox(height: 12),
                          Row(
                            children: [
                              Icon(Icons.access_time,
                                  color: AppColors.primary),
                              SizedBox(width: 8),
                              Text('Mon-Fri: 9:00 - 18:00'),
                            ],
                          ),
                        ],
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Close'),
                        ),
                      ],
                    ),
                  );
                },
              ),
              const SizedBox(height: 12),

              // About Us
              _buildSettingItem(
                icon: Icons.info_outline,
                title: AppStrings.aboutUs,
                trailing: const Icon(Icons.arrow_forward_ios,
                    color: AppColors.textGrey, size: 16),
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: const Text('About Us'),
                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: const Icon(
                              Icons.shopping_bag,
                              color: Colors.white,
                              size: 36,
                            ),
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'Universal Shop',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Version 1.0.0',
                            style: TextStyle(color: AppColors.textGrey),
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'Universal Shop is the best online shopping '
                                'platform. Quality products at affordable prices.',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: AppColors.textGrey),
                          ),
                        ],
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('OK'),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _languageTile({
    required BuildContext context,
    required ProfileBloc bloc,
    required String language,
    required String flag,
    required String selected,
  }) {
    final isSelected = selected == language;
    return ListTile(
      leading: Text(flag, style: const TextStyle(fontSize: 24)),
      title: Text(
        language,
        style: TextStyle(
          fontFamily: 'Poppins',
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
          color: isSelected ? AppColors.primary : AppColors.textDark,
        ),
      ),
      trailing: isSelected
          ? const Icon(Icons.check, color: AppColors.primary)
          : null,
      onTap: () {
        bloc.add(ChangeLanguageEvent(language: language)); // ✅
        AppLocale.changeLocale(language); // ✅ real til o'zgarishi
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Language changed to $language'),
            backgroundColor: AppColors.primary,
            duration: const Duration(seconds: 2),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        );
      },
    );
  }

  Widget _buildAccountTile(BuildContext context, ProfileState state) {
    return GestureDetector(
      onTap: () => _showEditProfile(context, state),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.lightSurface,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.lightCard,
              ),
              child: ClipOval(
                child: state.avatarUrl.isNotEmpty
                    ? Image.network(state.avatarUrl, fit: BoxFit.cover)
                    : const Icon(Icons.person, color: AppColors.textGrey),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(state.name, style: AppTextStyles.bodyMedium),
                  Text(state.email, style: AppTextStyles.caption),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios,
                color: AppColors.textGrey, size: 16),
          ],
        ),
      ),
    );
  }

  void _showEditProfile(BuildContext context, ProfileState state) {
    final bloc = context.read<ProfileBloc>();
    final nameController = TextEditingController(text: state.name);
    final emailController = TextEditingController(text: state.email);

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Edit Profile'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: 'Name',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: emailController,
              decoration: InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              bloc.add(UpdateProfileEvent(
                name: nameController.text,
                email: emailController.text,
              ));
              Navigator.pop(dialogContext);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text('Profile updated!'),
                  backgroundColor: AppColors.primary,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
            ),
            child: const Text(
              'Save',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingItem({
    required IconData icon,
    required String title,
    required Widget trailing,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.lightSurface,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(icon, color: AppColors.textDark, size: 22),
            const SizedBox(width: 16),
            Expanded(
              child: Text(title, style: AppTextStyles.bodyMedium),
            ),
            trailing,
          ],
        ),
      ),
    );
  }
}