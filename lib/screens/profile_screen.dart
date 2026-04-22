/// Profile Screen
///
/// Displays user profile information, workout stats summary,
/// achievements, and account settings

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/workout_provider.dart';
import '../providers/theme_provider.dart';
import '../routes/app_routes.dart';
import '../utils/helpers.dart';
import 'goals_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _headerAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _headerAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutCubic,
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final authProvider = context.watch<AuthProvider>();
    final workoutProvider = context.watch<WorkoutProvider>();

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Animated App Bar
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            automaticallyImplyLeading: false,
            flexibleSpace: FlexibleSpaceBar(
              background: _buildProfileHeader(colorScheme, authProvider),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.settings_outlined),
                onPressed: () =>
                    Navigator.pushNamed(context, AppRoutes.settings),
              ),
            ],
          ),

          // Profile Content
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Quick Stats
                  _buildStatsSection(workoutProvider, colorScheme),
                  const SizedBox(height: 24),

                  // Achievements
                  _buildAchievementsSection(workoutProvider, colorScheme),
                  const SizedBox(height: 24),

                  // Account Options
                  _buildAccountSection(authProvider, colorScheme),
                  const SizedBox(height: 24),

                  // App Info
                  _buildAppInfoSection(colorScheme),
                  const SizedBox(height: 100), // Bottom padding
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileHeader(
      ColorScheme colorScheme, AuthProvider authProvider) {
    final user = authProvider.user;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            colorScheme.primary,
            colorScheme.primary.withAlpha(180),
          ],
        ),
      ),
      child: SafeArea(
        child: FadeTransition(
          opacity: _headerAnimation,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Profile Avatar
              Hero(
                tag: 'profile_avatar',
                child: Container(
                  width: 84,
                  height: 84,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withAlpha(25),
                    border: Border.all(
                      color: Colors.white.withAlpha(200),
                      width: 3,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withAlpha(20),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: user?.photoUrl != null
                      ? ClipOval(
                          child: Image.network(
                            user!.photoUrl!,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Icon(
                              Icons.person_rounded,
                              size: 40,
                              color: colorScheme.onPrimary,
                            ),
                          ),
                        )
                      : Icon(
                          Icons.person_rounded,
                          size: 40,
                          color: colorScheme.onPrimary,
                        ),
                ),
              ),
              const SizedBox(height: 12),

              // Name
              Text(
                user?.name ?? 'Guest User',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: colorScheme.onPrimary,
                ),
              ),
              const SizedBox(height: 4),

              // Email
              Text(
                user?.email ?? 'Not logged in',
                style: TextStyle(
                  fontSize: 14,
                  color: colorScheme.onPrimary.withAlpha(200),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatsSection(
      WorkoutProvider workoutProvider, ColorScheme colorScheme) {
    final workouts = workoutProvider.workouts;
    final totalWorkouts = workouts.length;
    final totalDuration =
        workouts.fold<int>(0, (sum, w) => sum + w.durationMinutes);
    final totalCalories =
        workouts.fold<int>(0, (sum, w) => sum + (w.calories ?? 0));
    final currentStreak = _calculateStreak(workouts);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Your Progress',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 16),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.6,
          children: [
            _StatCard(
              icon: Icons.fitness_center_rounded,
              value: '$totalWorkouts',
              label: 'Total Workouts',
              color: colorScheme.primary,
              delay: 0,
            ),
            _StatCard(
              icon: Icons.timer_rounded,
              value: '${(totalDuration / 60).toStringAsFixed(1)}h',
              label: 'Total Time',
              color: colorScheme.secondary,
              delay: 100,
            ),
            _StatCard(
              icon: Icons.local_fire_department_rounded,
              value: '$totalCalories',
              label: 'Calories Burned',
              color: Colors.orange,
              delay: 200,
            ),
            _StatCard(
              icon: Icons.bolt_rounded,
              value: '$currentStreak',
              label: 'Day Streak',
              color: Colors.amber,
              delay: 300,
            ),
          ],
        ),
      ],
    );
  }

  int _calculateStreak(List workouts) {
    if (workouts.isEmpty) return 0;

    final sortedDates = workouts
        .map((w) => DateTime(w.date.year, w.date.month, w.date.day))
        .toSet()
        .toList()
      ..sort((a, b) => b.compareTo(a));

    int streak = 0;
    DateTime checkDate = DateTime.now();
    checkDate = DateTime(checkDate.year, checkDate.month, checkDate.day);

    for (final date in sortedDates) {
      if (date == checkDate ||
          date == checkDate.subtract(const Duration(days: 1))) {
        streak++;
        checkDate = date;
      } else {
        break;
      }
    }

    return streak;
  }

  Widget _buildAchievementsSection(
      WorkoutProvider workoutProvider, ColorScheme colorScheme) {
    final achievements = _calculateAchievements(workoutProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Achievements',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            TextButton(
              onPressed: () => _showAllAchievements(),
              child: const Text('See All'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 100,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: achievements.length,
            itemBuilder: (context, index) {
              final achievement = achievements[index];
              return TweenAnimationBuilder<double>(
                duration: Duration(milliseconds: 300 + (index * 100)),
                tween: Tween(begin: 0.0, end: 1.0),
                builder: (context, value, child) {
                  return Transform.scale(
                    scale: value,
                    child: child,
                  );
                },
                child: _AchievementBadge(
                  icon: achievement['icon'] as IconData,
                  title: achievement['title'] as String,
                  unlocked: achievement['unlocked'] as bool,
                  colorScheme: colorScheme,
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  List<Map<String, dynamic>> _calculateAchievements(WorkoutProvider provider) {
    final workouts = provider.workouts;
    final totalWorkouts = workouts.length;

    return [
      {
        'icon': Icons.star_rounded,
        'title': 'First Workout',
        'unlocked': totalWorkouts >= 1,
      },
      {
        'icon': Icons.emoji_events_rounded,
        'title': '10 Workouts',
        'unlocked': totalWorkouts >= 10,
      },
      {
        'icon': Icons.military_tech_rounded,
        'title': '50 Workouts',
        'unlocked': totalWorkouts >= 50,
      },
      {
        'icon': Icons.local_fire_department_rounded,
        'title': 'Week Streak',
        'unlocked': _calculateStreak(workouts) >= 7,
      },
      {
        'icon': Icons.timer_rounded,
        'title': '1 Hour',
        'unlocked':
            workouts.fold<int>(0, (sum, w) => sum + w.durationMinutes) >= 60,
      },
    ];
  }

  Widget _buildAccountSection(
      AuthProvider authProvider, ColorScheme colorScheme) {
    final themeProvider = context.watch<ThemeProvider>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Account',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 12),
        Card(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: colorScheme.outlineVariant),
          ),
          child: Column(
            children: [
              _buildOptionTile(
                icon: Icons.dark_mode_outlined,
                title: 'Dark Mode',
                trailing: Switch(
                  value: themeProvider.isDarkMode,
                  onChanged: (value) {
                    HapticFeedback.selectionClick();
                    themeProvider.toggleTheme();
                  },
                ),
              ),
              _buildDivider(colorScheme),
              _buildOptionTile(
                icon: Icons.notifications_outlined,
                title: 'Notifications',
                onTap: () => _showNotificationSettings(),
                trailing: const Icon(Icons.chevron_right_rounded),
              ),
              _buildDivider(colorScheme),
              _buildOptionTile(
                icon: Icons.flag_outlined,
                title: 'Fitness Goals',
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const GoalsScreen()),
                ),
                trailing: const Icon(Icons.chevron_right_rounded),
              ),
              _buildDivider(colorScheme),
              _buildOptionTile(
                icon: Icons.edit_outlined,
                title: 'Edit Profile',
                onTap: () => _showEditProfile(authProvider),
                trailing: const Icon(Icons.chevron_right_rounded),
              ),
              _buildDivider(colorScheme),
              _buildOptionTile(
                icon: Icons.logout_rounded,
                title: 'Sign Out',
                textColor: colorScheme.error,
                onTap: () => _confirmLogout(authProvider),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAppInfoSection(ColorScheme colorScheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'App',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 12),
        Card(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: colorScheme.outlineVariant),
          ),
          child: Column(
            children: [
              _buildOptionTile(
                icon: Icons.info_outline_rounded,
                title: 'About',
                onTap: () => _showAboutDialog(),
                trailing: Text(
                  'v1.0.0',
                  style: TextStyle(color: colorScheme.onSurfaceVariant),
                ),
              ),
              _buildDivider(colorScheme),
              _buildOptionTile(
                icon: Icons.privacy_tip_outlined,
                title: 'Privacy Policy',
                onTap: () => _showPrivacyPolicy(),
                trailing: const Icon(Icons.chevron_right_rounded),
              ),
              _buildDivider(colorScheme),
              _buildOptionTile(
                icon: Icons.help_outline_rounded,
                title: 'Help & Support',
                onTap: () => _showHelpSupport(),
                trailing: const Icon(Icons.chevron_right_rounded),
              ),
              _buildDivider(colorScheme),
              _buildOptionTile(
                icon: Icons.star_outline_rounded,
                title: 'Rate App',
                onTap: () => _rateApp(),
                trailing: const Icon(Icons.chevron_right_rounded),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildOptionTile({
    required IconData icon,
    required String title,
    Widget? trailing,
    VoidCallback? onTap,
    Color? textColor,
  }) {
    return ListTile(
      leading: Icon(icon, color: textColor),
      title: Text(
        title,
        style: TextStyle(color: textColor),
      ),
      trailing: trailing,
      onTap: onTap,
    );
  }

  Widget _buildDivider(ColorScheme colorScheme) {
    return Divider(
      height: 1,
      indent: 56,
      color: colorScheme.outlineVariant,
    );
  }

  void _showAllAchievements() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.6,
        maxChildSize: 0.9,
        minChildSize: 0.4,
        expand: false,
        builder: (context, scrollController) {
          final achievements = _calculateAchievements(
            context.read<WorkoutProvider>(),
          );
          return Column(
            children: [
              Container(
                margin: const EdgeInsets.symmetric(vertical: 12),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'All Achievements',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ),
              Expanded(
                child: GridView.builder(
                  controller: scrollController,
                  padding: const EdgeInsets.all(16),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    childAspectRatio: 0.8,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                  ),
                  itemCount: achievements.length,
                  itemBuilder: (context, index) {
                    final achievement = achievements[index];
                    return _AchievementBadge(
                      icon: achievement['icon'] as IconData,
                      title: achievement['title'] as String,
                      unlocked: achievement['unlocked'] as bool,
                      colorScheme: Theme.of(context).colorScheme,
                      large: true,
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  void _showNotificationSettings() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Notification Settings'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SwitchListTile(
              title: const Text('Workout Reminders'),
              subtitle: const Text('Daily reminder to work out'),
              value: true,
              onChanged: (value) {},
            ),
            SwitchListTile(
              title: const Text('Achievements'),
              subtitle: const Text('When you unlock achievements'),
              value: true,
              onChanged: (value) {},
            ),
            SwitchListTile(
              title: const Text('Weekly Summary'),
              subtitle: const Text('Weekly progress report'),
              value: false,
              onChanged: (value) {},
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
  }

  void _showEditProfile(AuthProvider authProvider) {
    final nameController = TextEditingController(
      text: authProvider.user?.name ?? '',
    );

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          left: 24,
          right: 24,
          top: 24,
          bottom: MediaQuery.of(context).viewInsets.bottom + 24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              margin: const EdgeInsets.only(bottom: 16),
              child: Text(
                'Edit Profile',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ),
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: 'Name',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: () async {
                await authProvider.updateProfile(
                  name: nameController.text.trim(),
                );
                if (mounted) {
                  Navigator.pop(context);
                  SnackBarHelper.showSuccess(context, 'Profile updated');
                }
              },
              child: const Text('Save Changes'),
            ),
          ],
        ),
      ),
    );
  }

  void _confirmLogout(AuthProvider authProvider) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Sign Out'),
        content: const Text('Are you sure you want to sign out?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () async {
              await authProvider.logout();
              if (mounted) {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  AppRoutes.login,
                  (route) => false,
                );
              }
            },
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            child: const Text('Sign Out'),
          ),
        ],
      ),
    );
  }

  void _showAboutDialog() {
    showAboutDialog(
      context: context,
      applicationName: 'Workout Logger',
      applicationVersion: '1.0.0',
      applicationIcon: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primaryContainer,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(
          Icons.fitness_center_rounded,
          size: 32,
          color: Theme.of(context).colorScheme.primary,
        ),
      ),
      children: [
        const Text(
          'A comprehensive workout tracking app built with Flutter. '
          'Track your fitness journey, set goals, and achieve more!',
        ),
      ],
    );
  }

  void _showPrivacyPolicy() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Scaffold(
          appBar: AppBar(title: const Text('Privacy Policy')),
          body: const SingleChildScrollView(
            padding: EdgeInsets.all(16),
            child: Text(
              'Privacy Policy\n\n'
              'Last updated: 2026\n\n'
              '1. Information We Collect\n'
              'We collect workout data you provide including exercise types, '
              'durations, and notes. This data is stored locally on your device.\n\n'
              '2. How We Use Your Information\n'
              'Your workout data is used solely to provide the app\'s features '
              'such as tracking progress and generating statistics.\n\n'
              '3. Data Security\n'
              'We implement appropriate security measures to protect your data. '
              'Your information is stored locally and not shared with third parties.\n\n'
              '4. Your Rights\n'
              'You can delete your data at any time through the app settings.\n\n'
              '5. Contact Us\n'
              'If you have questions about this policy, contact us at support@workoutlogger.com',
            ),
          ),
        ),
      ),
    );
  }

  void _showHelpSupport() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Help & Support',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 24),
            ListTile(
              leading: const Icon(Icons.email_outlined),
              title: const Text('Email Support'),
              subtitle: const Text('support@workoutlogger.com'),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.help_outline),
              title: const Text('FAQs'),
              subtitle: const Text('Frequently asked questions'),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.feedback_outlined),
              title: const Text('Send Feedback'),
              subtitle: const Text('Help us improve'),
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }

  void _rateApp() {
    SnackBarHelper.showSuccess(context, 'Thanks for your support!');
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  final Color color;
  final int delay;

  const _StatCard({
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
    required this.delay,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return TweenAnimationBuilder<double>(
      duration: Duration(milliseconds: 400 + delay),
      tween: Tween(begin: 0.0, end: 1.0),
      builder: (context, animValue, child) {
        return Transform.scale(
          scale: animValue,
          child: Opacity(
            opacity: animValue,
            child: child,
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withAlpha(12),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: color.withAlpha(30)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color.withAlpha(25),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, color: color, size: 20),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    value,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: color,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AchievementBadge extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool unlocked;
  final ColorScheme colorScheme;
  final bool large;

  const _AchievementBadge({
    required this.icon,
    required this.title,
    required this.unlocked,
    required this.colorScheme,
    this.large = false,
  });

  @override
  Widget build(BuildContext context) {
    final size = large ? 60.0 : 48.0;
    final iconSize = large ? 28.0 : 24.0;

    return Container(
      width: large ? null : 90,
      margin: EdgeInsets.only(right: large ? 0 : 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: unlocked
                  ? LinearGradient(
                      colors: [Colors.amber, Colors.orange.shade700],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    )
                  : null,
              color: unlocked ? null : colorScheme.surfaceContainerHighest,
              boxShadow: unlocked
                  ? [
                      BoxShadow(
                        color: Colors.amber.withAlpha(60),
                        blurRadius: 8,
                        spreadRadius: 2,
                      ),
                    ]
                  : null,
            ),
            child: Icon(
              icon,
              size: iconSize,
              color: unlocked ? Colors.white : colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 11,
              fontWeight: unlocked ? FontWeight.w600 : FontWeight.normal,
              color: unlocked
                  ? colorScheme.onSurface
                  : colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
