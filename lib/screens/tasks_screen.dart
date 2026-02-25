import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../models/task_model.dart';
import '../providers/task_provider.dart';
import '../themes/cyber_theme.dart';
import '../widgets/animated_background.dart';
import '../widgets/cyber_app_bar.dart';
import '../widgets/neon_button.dart';
import '../widgets/status_badge.dart';
import '../widgets/task_card.dart';
import 'add_task_screen.dart';

class TasksScreen extends StatefulWidget {
  final String? initialFilter;

  const TasksScreen({super.key, this.initialFilter});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  String _selectedStatus = 'all';
  String _selectedPriority = 'all';
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    if (widget.initialFilter != null) {
      _selectedStatus = widget.initialFilter!;
    }
  }

  List<Task> _getFilteredTasks(TaskProvider provider) {
    List<Task> tasks = provider.tasks;

    // Filter by status
    if (_selectedStatus != 'all') {
      switch (_selectedStatus) {
        case 'todo':
          tasks = tasks.where((t) => t.status == TaskStatus.todo).toList();
          break;
        case 'inProgress':
          tasks = tasks.where((t) => t.status == TaskStatus.inProgress).toList();
          break;
        case 'done':
          tasks = tasks.where((t) => t.status == TaskStatus.done).toList();
          break;
      }
    }

    // Filter by priority
    if (_selectedPriority != 'all') {
      switch (_selectedPriority) {
        case 'low':
          tasks = tasks.where((t) => t.priority == TaskPriority.low).toList();
          break;
        case 'medium':
          tasks = tasks.where((t) => t.priority == TaskPriority.medium).toList();
          break;
        case 'high':
          tasks = tasks.where((t) => t.priority == TaskPriority.high).toList();
          break;
      }
    }

    // Filter by search query
    if (_searchQuery.isNotEmpty) {
      tasks = tasks.where((t) {
        return t.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            t.description.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            t.tags.any((tag) => tag.toLowerCase().contains(_searchQuery.toLowerCase()));
      }).toList();
    }

    return tasks;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CyberAppBar(
        title: 'OPERATIONS',
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<TaskProvider>().resetToSampleData();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'DATA REFRESHED',
                    style: CyberTheme.hackerText,
                  ),
                  backgroundColor: CyberTheme.darkGrey,
                ),
              );
            },
          ),
        ],
      ),
      body: AnimatedBackground(
        child: SafeArea(
          child: Consumer<TaskProvider>(
            builder: (context, taskProvider, child) {
              final filteredTasks = _getFilteredTasks(taskProvider);

              return Column(
                children: [
                  // Search Bar
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: CyberTheme.neonCyan.withValues(alpha: 0.2),
                            blurRadius: 15,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: TextField(
                        onChanged: (value) {
                          setState(() {
                            _searchQuery = value;
                          });
                        },
                        style: CyberTheme.bodyText.copyWith(
                          color: Colors.white,
                          fontSize: 14,
                        ),
                        decoration: InputDecoration(
                          hintText: 'Search operations...',
                          hintStyle: CyberTheme.bodyText.copyWith(
                            color: Colors.white38,
                            fontSize: 14,
                          ),
                          prefixIcon: const Icon(
                            Icons.search,
                            color: CyberTheme.neonCyan,
                          ),
                          suffixIcon: _searchQuery.isNotEmpty
                              ? GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      _searchQuery = '';
                                    });
                                  },
                                  child: const Icon(
                                    Icons.clear,
                                    color: Colors.white54,
                                    size: 20,
                                  ),
                                )
                              : null,
                          filled: true,
                          fillColor: CyberTheme.midGrey.withValues(alpha: 0.5),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: CyberTheme.neonCyan.withValues(alpha: 0.3),
                              width: 1,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: CyberTheme.neonCyan.withValues(alpha: 0.3),
                              width: 1,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(
                              color: CyberTheme.neonCyan,
                              width: 2,
                            ),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Status Filters
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          StatusBadge(
                            label: 'ALL',
                            color: CyberTheme.neonCyan,
                            isActive: _selectedStatus == 'all',
                            onTap: () => setState(() => _selectedStatus = 'all'),
                          ),
                          const SizedBox(width: 8),
                          StatusBadge(
                            label: 'TO-DO',
                            color: CyberTheme.todoColor,
                            icon: Icons.radio_button_unchecked,
                            isActive: _selectedStatus == 'todo',
                            onTap: () => setState(() => _selectedStatus = 'todo'),
                          ),
                          const SizedBox(width: 8),
                          StatusBadge(
                            label: 'IN PROGRESS',
                            color: CyberTheme.inProgressColor,
                            icon: Icons.timelapse,
                            isActive: _selectedStatus == 'inProgress',
                            onTap: () => setState(() => _selectedStatus = 'inProgress'),
                          ),
                          const SizedBox(width: 8),
                          StatusBadge(
                            label: 'DONE',
                            color: CyberTheme.doneColor,
                            icon: Icons.check_circle,
                            isActive: _selectedStatus == 'done',
                            onTap: () => setState(() => _selectedStatus = 'done'),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Priority Filters
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          PriorityBadge(
                            label: 'ALL PRIORITY',
                            color: CyberTheme.neonCyan,
                            isActive: _selectedPriority == 'all',
                            onTap: () => setState(() => _selectedPriority = 'all'),
                          ),
                          const SizedBox(width: 8),
                          PriorityBadge(
                            label: 'HIGH',
                            color: CyberTheme.highPriorityColor,
                            isActive: _selectedPriority == 'high',
                            onTap: () => setState(() => _selectedPriority = 'high'),
                          ),
                          const SizedBox(width: 8),
                          PriorityBadge(
                            label: 'MEDIUM',
                            color: CyberTheme.mediumPriorityColor,
                            isActive: _selectedPriority == 'medium',
                            onTap: () => setState(() => _selectedPriority = 'medium'),
                          ),
                          const SizedBox(width: 8),
                          PriorityBadge(
                            label: 'LOW',
                            color: CyberTheme.lowPriorityColor,
                            isActive: _selectedPriority == 'low',
                            onTap: () => setState(() => _selectedPriority = 'low'),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Task Count
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'SHOWING ${filteredTasks.length} OPERATIONS',
                          style: CyberTheme.hackerText.copyWith(
                            color: Colors.white54,
                            fontSize: 12,
                          ),
                        ),
                        if (_selectedStatus != 'all' || _selectedPriority != 'all')
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                _selectedStatus = 'all';
                                _selectedPriority = 'all';
                              });
                            },
                            child: Text(
                              'CLEAR FILTERS',
                              style: CyberTheme.hackerText.copyWith(
                                color: CyberTheme.neonCyan,
                                fontSize: 11,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Tasks List
                  Expanded(
                    child: filteredTasks.isEmpty
                        ? _buildEmptyState()
                        : ListView.builder(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            itemCount: filteredTasks.length,
                            itemBuilder: (context, index) {
                              final task = filteredTasks[index];
                              return TaskCard(
                                task: task,
                                onStatusChange: () {
                                  taskProvider.toggleTaskStatus(task.id);
                                },
                                onDelete: () {
                                  _showDeleteConfirmation(context, task);
                                },
                              );
                            },
                          ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddTaskScreen()),
          );
        },
        icon: const Icon(Icons.add),
        label: Text(
          'NEW OP',
          style: CyberTheme.hackerText.copyWith(fontSize: 12),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.folder_open_outlined,
            size: 64,
            color: CyberTheme.neonCyan.withValues(alpha: 0.3),
          ),
          const SizedBox(height: 16),
          Text(
            'NO OPERATIONS FOUND',
            style: CyberTheme.cyberText.copyWith(
              color: Colors.white54,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Create a new task to get started',
            style: CyberTheme.bodyText.copyWith(
              color: Colors.white38,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 24),
          NeonButton(
            text: 'CREATE TASK',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AddTaskScreen()),
              );
            },
          ),
        ],
      ),
    ).animate().fadeIn(duration: 500.ms);
  }

  void _showDeleteConfirmation(BuildContext context, Task task) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: CyberTheme.darkGrey,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color: CyberTheme.neonRed.withValues(alpha: 0.5),
            width: 1,
          ),
        ),
        title: Text(
          'CONFIRM DELETION',
          style: CyberTheme.cyberText.copyWith(
            color: CyberTheme.neonRed,
            fontSize: 18,
          ),
        ),
        content: Text(
          'Are you sure you want to delete "${task.title}"? This action cannot be undone.',
          style: CyberTheme.bodyText.copyWith(
            color: Colors.white70,
            fontSize: 14,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'CANCEL',
              style: CyberTheme.hackerText.copyWith(
                color: Colors.white54,
              ),
            ),
          ),
          NeonButton(
            text: 'DELETE',
            color: CyberTheme.neonRed,
            onPressed: () {
              context.read<TaskProvider>().deleteTask(task.id);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'OPERATION DELETED',
                    style: CyberTheme.hackerText.copyWith(
                      color: CyberTheme.neonRed,
                    ),
                  ),
                  backgroundColor: CyberTheme.darkGrey,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

