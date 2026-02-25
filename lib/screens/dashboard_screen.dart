import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../providers/task_provider.dart';
import '../themes/cyber_theme.dart';
import '../widgets/animated_background.dart';
import '../widgets/stat_card.dart';
import '../widgets/task_card.dart';
import 'tasks_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBackground(
        child: SafeArea(
          child: Consumer<TaskProvider>(
            builder: (context, taskProvider, child) {
              return CustomScrollView(
                slivers: [
                  // App Bar
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'SYSTEM STATUS: ONLINE',
                                    style: CyberTheme.hackerText.copyWith(
                                      color: CyberTheme.neonGreen,
                                      fontSize: 12,
                                      letterSpacing: 2,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    'DASHBOARD',
                                    style: CyberTheme.cyberText.copyWith(
                                      fontSize: 28,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                      shadows: CyberTheme.neonGlow(
                                        CyberTheme.neonCyan,
                                        blur: 15,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: CyberTheme.neonCyan.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: CyberTheme.neonCyan.withValues(alpha: 0.3),
                                    width: 1,
                                  ),
                                ),
                                child: Icon(
                                  Icons.notifications_outlined,
                                  color: CyberTheme.neonCyan.withValues(alpha: 0.8),
                                  size: 24,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Stats Grid
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    sliver: SliverGrid(
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 1.1,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                      ),
                      delegate: SliverChildListDelegate([
                        StatCard(
                          title: 'TOTAL TASKS',
                          value: taskProvider.totalTasks.toString(),
                          icon: Icons.assignment_outlined,
                          color: CyberTheme.neonCyan,
                          onTap: () => _navigateToTasks(context),
                        ),
                        StatCard(
                          title: 'IN PROGRESS',
                          value: taskProvider.inProgressCount.toString(),
                          icon: Icons.timelapse,
                          color: CyberTheme.neonOrange,
                          subtitle: 'ACTIVE',
                          onTap: () => _navigateToTasks(context, filter: 'inProgress'),
                        ),
                        StatCard(
                          title: 'COMPLETED',
                          value: taskProvider.doneCount.toString(),
                          icon: Icons.check_circle_outline,
                          color: CyberTheme.neonGreen,
                          subtitle: '${taskProvider.completionPercentage.toStringAsFixed(0)}%',
                          onTap: () => _navigateToTasks(context, filter: 'done'),
                        ),
                        StatCard(
                          title: 'HIGH PRIORITY',
                          value: taskProvider.highPriorityCount.toString(),
                          icon: Icons.priority_high,
                          color: CyberTheme.neonRed,
                          subtitle: 'URGENT',
                          onTap: () => _navigateToTasks(context, filter: 'high'),
                        ),
                      ]),
                    ),
                  ),

                  // Section Title - Recent Tasks
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'RECENT OPERATIONS',
                            style: CyberTheme.cyberText.copyWith(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                          GestureDetector(
                            onTap: () => _navigateToTasks(context),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: CyberTheme.neonPurple.withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: CyberTheme.neonPurple.withValues(alpha: 0.5),
                                  width: 1,
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    'VIEW ALL',
                                    style: CyberTheme.hackerText.copyWith(
                                      color: CyberTheme.neonPurple,
                                      fontSize: 11,
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  const Icon(
                                    Icons.arrow_forward,
                                    color: CyberTheme.neonPurple,
                                    size: 14,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Recent Tasks List
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    sliver: SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final tasks = taskProvider.tasks.take(3).toList();
                          if (index >= tasks.length) return null;

                          final task = tasks[index];
                          return TaskCard(
                            task: task,
                            onTap: () => _showTaskDetails(context, task),
                            onStatusChange: () {
                              taskProvider.toggleTaskStatus(task.id);
                            },
                          );
                        },
                        childCount: taskProvider.tasks.take(3).length,
                      ),
                    ),
                  ),

                  // Progress Section
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          gradient: LinearGradient(
                            colors: [
                              CyberTheme.darkGrey.withValues(alpha: 0.9),
                              CyberTheme.midGrey.withValues(alpha: 0.4),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          border: Border.all(
                            color: CyberTheme.neonGreen.withValues(alpha: 0.3),
                            width: 1,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'MISSION PROGRESS',
                                  style: CyberTheme.cyberText.copyWith(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: CyberTheme.neonGreen.withValues(alpha: 0.2),
                                    borderRadius: BorderRadius.circular(6),
                                    border: Border.all(
                                      color: CyberTheme.neonGreen.withValues(alpha: 0.5),
                                      width: 1,
                                    ),
                                  ),
                                  child: Text(
                                    '${taskProvider.completionPercentage.toStringAsFixed(1)}%',
                                    style: CyberTheme.hackerText.copyWith(
                                      color: CyberTheme.neonGreen,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: LinearProgressIndicator(
                                value: taskProvider.completionPercentage / 100,
                                backgroundColor: CyberTheme.midGrey.withValues(alpha: 0.5),
                                valueColor: const AlwaysStoppedAnimation<Color>(
                                  CyberTheme.neonGreen,
                                ),
                                minHeight: 12,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                _buildStatusIndicator(
                                  'TO-DO',
                                  taskProvider.todoCount,
                                  CyberTheme.todoColor,
                                ),
                                _buildStatusIndicator(
                                  'IN PROGRESS',
                                  taskProvider.inProgressCount,
                                  CyberTheme.inProgressColor,
                                ),
                                _buildStatusIndicator(
                                  'DONE',
                                  taskProvider.doneCount,
                                  CyberTheme.doneColor,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ).animate().fadeIn(delay: 600.ms, duration: 500.ms),
                  ),

                  const SliverToBoxAdapter(
                    child: SizedBox(height: 20),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildStatusIndicator(String label, int count, Color color) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color,
            boxShadow: [
              BoxShadow(
                color: color.withValues(alpha: 0.6),
                blurRadius: 6,
                spreadRadius: 1,
              ),
            ],
          ),
        ),
        const SizedBox(width: 6),
        Text(
          '$label: ',
          style: CyberTheme.hackerText.copyWith(
            color: Colors.white54,
            fontSize: 11,
          ),
        ),
        Text(
          count.toString(),
          style: CyberTheme.hackerText.copyWith(
            color: color,
            fontSize: 11,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  void _navigateToTasks(BuildContext context, {String? filter}) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => TasksScreen(initialFilter: filter),
      ),
    );
  }

  void _showTaskDetails(BuildContext context, task) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: CyberTheme.darkGrey.withValues(alpha: 0.98),
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(20),
          ),
          border: Border.all(
            color: CyberTheme.neonCyan.withValues(alpha: 0.3),
            width: 1,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: CyberTheme.neonCyan.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 20),
            TaskCard(task: task),
          ],
        ),
      ),
    );
  }
}

