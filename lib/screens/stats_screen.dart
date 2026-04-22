/// Stats Screen
///
/// Comprehensive workout statistics with charts, progress tracking,
/// and animated visualizations

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/workout_provider.dart';
import '../models/workout.dart';
import '../utils/helpers.dart';

class StatsScreen extends StatefulWidget {
  const StatsScreen({super.key});

  @override
  State<StatsScreen> createState() => _StatsScreenState();
}

class _StatsScreenState extends State<StatsScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  String _selectedPeriod = 'week';

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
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
    final workoutProvider = context.watch<WorkoutProvider>();
    final workouts = workoutProvider.workouts;

    final stats = _calculateStats(workouts);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Statistics'),
        automaticallyImplyLeading: false,
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.filter_list_rounded),
            onSelected: (value) => setState(() => _selectedPeriod = value),
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'week',
                child: Row(
                  children: [
                    if (_selectedPeriod == 'week')
                      Icon(Icons.check, color: colorScheme.primary, size: 20),
                    if (_selectedPeriod == 'week') const SizedBox(width: 8),
                    const Text('This Week'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'month',
                child: Row(
                  children: [
                    if (_selectedPeriod == 'month')
                      Icon(Icons.check, color: colorScheme.primary, size: 20),
                    if (_selectedPeriod == 'month') const SizedBox(width: 8),
                    const Text('This Month'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'year',
                child: Row(
                  children: [
                    if (_selectedPeriod == 'year')
                      Icon(Icons.check, color: colorScheme.primary, size: 20),
                    if (_selectedPeriod == 'year') const SizedBox(width: 8),
                    const Text('This Year'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'all',
                child: Row(
                  children: [
                    if (_selectedPeriod == 'all')
                      Icon(Icons.check, color: colorScheme.primary, size: 20),
                    if (_selectedPeriod == 'all') const SizedBox(width: 8),
                    const Text('All Time'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: workouts.isEmpty
          ? _buildEmptyState(colorScheme)
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Period Label
                  _buildPeriodLabel(colorScheme),
                  const SizedBox(height: 16),

                  // Summary Cards
                  _buildSummaryCards(stats, colorScheme),
                  const SizedBox(height: 24),

                  // Weekly Activity Chart
                  _buildWeeklyChart(workouts, colorScheme),
                  const SizedBox(height: 24),

                  // Workout Type Distribution
                  _buildTypeDistribution(stats, colorScheme),
                  const SizedBox(height: 24),

                  // Recent Activity
                  _buildRecentActivity(workouts, colorScheme),
                  const SizedBox(height: 100),
                ],
              ),
            ),
    );
  }

  Widget _buildEmptyState(ColorScheme colorScheme) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.insights_rounded,
            size: 80,
            color: colorScheme.onSurfaceVariant.withAlpha(100),
          ),
          const SizedBox(height: 16),
          Text(
            'No Statistics Yet',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            'Start logging workouts to see your progress',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildPeriodLabel(ColorScheme colorScheme) {
    final labels = {
      'week': 'This Week',
      'month': 'This Month',
      'year': 'This Year',
      'all': 'All Time',
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      decoration: BoxDecoration(
        color: colorScheme.primary.withAlpha(15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colorScheme.primary.withAlpha(30)),
      ),
      child: Text(
        labels[_selectedPeriod]!,
        style: TextStyle(
          color: colorScheme.primary,
          fontWeight: FontWeight.w600,
          fontSize: 13,
        ),
      ),
    );
  }

  Widget _buildSummaryCards(
      Map<String, dynamic> stats, ColorScheme colorScheme) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.4,
      children: [
        _AnimatedStatCard(
          animation: _animationController,
          delay: 0.0,
          icon: Icons.fitness_center_rounded,
          title: 'Workouts',
          value: '${stats['totalWorkouts']}',
          color: colorScheme.primary,
        ),
        _AnimatedStatCard(
          animation: _animationController,
          delay: 0.1,
          icon: Icons.timer_rounded,
          title: 'Total Time',
          value: _formatDuration(stats['totalDuration']),
          color: colorScheme.secondary,
        ),
        _AnimatedStatCard(
          animation: _animationController,
          delay: 0.2,
          icon: Icons.local_fire_department_rounded,
          title: 'Calories',
          value: '${stats['totalCalories']}',
          color: const Color(0xFFF39C12),
        ),
        _AnimatedStatCard(
          animation: _animationController,
          delay: 0.3,
          icon: Icons.speed_rounded,
          title: 'Avg Duration',
          value: '${stats['avgDuration']} min',
          color: Colors.teal,
        ),
      ],
    );
  }

  Widget _buildWeeklyChart(List<Workout> workouts, ColorScheme colorScheme) {
    final weekData = _getWeekData(workouts);
    final maxValue = weekData.reduce((a, b) => a > b ? a : b);
    final normalizedData =
        weekData.map((v) => maxValue > 0 ? v / maxValue : 0.0).toList();

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: colorScheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Weekly Activity',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    '${weekData.reduce((a, b) => a + b)} min',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: colorScheme.primary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 120,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: List.generate(7, (index) {
                  final days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
                  final isToday = index == DateTime.now().weekday - 1;

                  return Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      _AnimatedBar(
                        animation: _animationController,
                        delay: 0.1 * index,
                        value: normalizedData[index],
                        isToday: isToday,
                        colorScheme: colorScheme,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        days[index],
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight:
                              isToday ? FontWeight.bold : FontWeight.normal,
                          color: isToday
                              ? colorScheme.primary
                              : colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTypeDistribution(
      Map<String, dynamic> stats, ColorScheme colorScheme) {
    final typeData = stats['typeDistribution'] as Map<String, int>;
    if (typeData.isEmpty) return const SizedBox();

    final total = typeData.values.fold<int>(0, (a, b) => a + b);
    final colors = [
      const Color(0xFFE74C3C),
      const Color(0xFF3498DB),
      const Color(0xFF9B59B6),
      const Color(0xFF27AE60),
      const Color(0xFFF39C12),
    ];

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: colorScheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Workout Types',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 20),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: SizedBox(
                height: 12,
                child: Row(
                  children:
                      typeData.entries.toList().asMap().entries.map((entry) {
                    final index = entry.key;
                    final data = entry.value;
                    final percentage = total > 0 ? data.value / total : 0.0;

                    return Expanded(
                      flex: (percentage * 100).round().clamp(1, 100),
                      child: AnimatedBuilder(
                        animation: _animationController,
                        builder: (context, child) {
                          return Container(
                            color: colors[index % colors.length].withAlpha(
                                (255 * _animationController.value).round()),
                          );
                        },
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 16,
              runSpacing: 8,
              children: typeData.entries.toList().asMap().entries.map((entry) {
                final index = entry.key;
                final data = entry.value;
                final percentage =
                    total > 0 ? (data.value / total * 100).round() : 0;

                return Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: colors[index % colors.length],
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${data.key} ($percentage%)',
                      style: const TextStyle(fontSize: 13),
                    ),
                  ],
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentActivity(List<Workout> workouts, ColorScheme colorScheme) {
    final recent = workouts.take(5).toList();
    if (recent.isEmpty) return const SizedBox();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Recent Activity',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 12),
        ...recent.asMap().entries.map((entry) {
          final index = entry.key;
          final workout = entry.value;

          return TweenAnimationBuilder<double>(
            duration: Duration(milliseconds: 300 + (index * 100)),
            tween: Tween(begin: 0.0, end: 1.0),
            builder: (context, value, child) {
              return Opacity(
                opacity: value,
                child: Transform.translate(
                  offset: Offset(20 * (1 - value), 0),
                  child: child,
                ),
              );
            },
            child: Card(
              elevation: 0,
              margin: const EdgeInsets.only(bottom: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(color: colorScheme.outlineVariant),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 4,
                ),
                leading: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    _getWorkoutIcon(workout.type),
                    color: colorScheme.primary,
                    size: 20,
                  ),
                ),
                title: Text(
                  workout.title,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: Text(
                  '${workout.durationMinutes} min • ${workout.type}',
                  style: TextStyle(
                    fontSize: 12,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                trailing: Text(
                  DateHelper.formatRelativeDate(workout.date),
                  style: TextStyle(
                    fontSize: 12,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ),
          );
        }),
      ],
    );
  }

  Map<String, dynamic> _calculateStats(List<Workout> workouts) {
    final filtered = _filterByPeriod(workouts);

    final totalWorkouts = filtered.length;
    final totalDuration =
        filtered.fold<int>(0, (sum, w) => sum + w.durationMinutes);
    final totalCalories =
        filtered.fold<int>(0, (sum, w) => sum + (w.calories ?? 0));
    final avgDuration =
        totalWorkouts > 0 ? (totalDuration / totalWorkouts).round() : 0;

    final typeDistribution = <String, int>{};
    for (final workout in filtered) {
      typeDistribution[workout.type] =
          (typeDistribution[workout.type] ?? 0) + 1;
    }

    return {
      'totalWorkouts': totalWorkouts,
      'totalDuration': totalDuration,
      'totalCalories': totalCalories,
      'avgDuration': avgDuration,
      'typeDistribution': typeDistribution,
    };
  }

  List<Workout> _filterByPeriod(List<Workout> workouts) {
    final now = DateTime.now();
    DateTime start;

    switch (_selectedPeriod) {
      case 'week':
        start = now.subtract(Duration(days: now.weekday - 1));
        break;
      case 'month':
        start = DateTime(now.year, now.month, 1);
        break;
      case 'year':
        start = DateTime(now.year, 1, 1);
        break;
      default:
        return workouts;
    }

    start = DateTime(start.year, start.month, start.day);
    return workouts
        .where((w) =>
            w.date.isAfter(start) ||
            (w.date.year == start.year &&
                w.date.month == start.month &&
                w.date.day == start.day))
        .toList();
  }

  List<int> _getWeekData(List<Workout> workouts) {
    final now = DateTime.now();
    final weekStart = now.subtract(Duration(days: now.weekday - 1));
    final data = List<int>.filled(7, 0);

    for (final workout in workouts) {
      final dayDiff = workout.date
          .difference(DateTime(
            weekStart.year,
            weekStart.month,
            weekStart.day,
          ))
          .inDays;

      if (dayDiff >= 0 && dayDiff < 7) {
        data[dayDiff] += workout.durationMinutes;
      }
    }

    return data;
  }

  String _formatDuration(int minutes) {
    if (minutes < 60) return '$minutes min';
    final hours = minutes ~/ 60;
    final mins = minutes % 60;
    return mins > 0 ? '${hours}h ${mins}m' : '${hours}h';
  }

  IconData _getWorkoutIcon(String type) {
    switch (type.toLowerCase()) {
      case 'cardio':
        return Icons.directions_run_rounded;
      case 'strength':
        return Icons.fitness_center_rounded;
      case 'flexibility':
        return Icons.self_improvement_rounded;
      case 'sports':
        return Icons.sports_soccer_rounded;
      default:
        return Icons.fitness_center_rounded;
    }
  }
}

class _AnimatedStatCard extends StatelessWidget {
  final Animation<double> animation;
  final double delay;
  final IconData icon;
  final String title;
  final String value;
  final Color color;

  const _AnimatedStatCard({
    required this.animation,
    required this.delay,
    required this.icon,
    required this.title,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        final progress =
            ((animation.value - delay) / (1 - delay)).clamp(0.0, 1.0);
        return Opacity(
          opacity: progress,
          child: Transform.scale(
            scale: 0.8 + (0.2 * progress),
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
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withAlpha(25),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: color,
                  ),
                ),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _AnimatedBar extends StatelessWidget {
  final Animation<double> animation;
  final double delay;
  final double value;
  final bool isToday;
  final ColorScheme colorScheme;

  const _AnimatedBar({
    required this.animation,
    required this.delay,
    required this.value,
    required this.isToday,
    required this.colorScheme,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        final progress =
            ((animation.value - delay) / (1 - delay)).clamp(0.0, 1.0);
        final height = 80 * value * progress;

        return Container(
          width: 26,
          height: height.clamp(4.0, 80.0),
          decoration: BoxDecoration(
            color: isToday
                ? colorScheme.primary
                : colorScheme.primary.withAlpha(60),
            borderRadius: BorderRadius.circular(8),
          ),
        );
      },
    );
  }
}
