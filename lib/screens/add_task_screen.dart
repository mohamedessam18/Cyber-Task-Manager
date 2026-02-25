import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../models/task_model.dart';
import '../providers/task_provider.dart';
import '../themes/cyber_theme.dart';
import '../widgets/animated_background.dart';
import '../widgets/cyber_app_bar.dart';
import '../widgets/neon_button.dart';
import '../widgets/neon_input.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _tagsController = TextEditingController();

  TaskPriority _selectedPriority = TaskPriority.medium;
  TaskStatus _selectedStatus = TaskStatus.todo;
  DateTime? _selectedDueDate;

  final List<String> _tags = [];

  void _addTag() {
    final tag = _tagsController.text.trim();
    if (tag.isNotEmpty && !_tags.contains(tag)) {
      setState(() {
        _tags.add(tag);
        _tagsController.clear();
      });
    }
  }

  void _removeTag(String tag) {
    setState(() {
      _tags.remove(tag);
    });
  }

  Future<void> _selectDueDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.dark(
              primary: CyberTheme.neonCyan,
              onPrimary: Colors.black,
              surface: CyberTheme.darkGrey,
              onSurface: Colors.white,
            ), dialogTheme: const DialogThemeData(backgroundColor: CyberTheme.darkGrey),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        _selectedDueDate = picked;
      });
    }
  }

  void _saveTask() {
    if (_formKey.currentState?.validate() ?? false) {
      final newTask = Task(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim(),
        status: _selectedStatus,
        priority: _selectedPriority,
        createdAt: DateTime.now(),
        dueDate: _selectedDueDate,
        tags: List.from(_tags),
      );

      context.read<TaskProvider>().addTask(newTask);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'OPERATION CREATED SUCCESSFULLY',
            style: CyberTheme.hackerText.copyWith(
              color: CyberTheme.neonGreen,
            ),
          ),
          backgroundColor: CyberTheme.darkGrey,
        ),
      );

      Navigator.pop(context);
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _tagsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CyberAppBar(
        title: 'NEW OPERATION',
      ),
      body: AnimatedBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      gradient: LinearGradient(
                        colors: [
                          CyberTheme.neonPurple.withValues(alpha: 0.2),
                          CyberTheme.neonCyan.withValues(alpha: 0.1),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      border: Border.all(
                        color: CyberTheme.neonCyan.withValues(alpha: 0.3),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: CyberTheme.neonCyan.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: CyberTheme.neonCyan.withValues(alpha: 0.5),
                              width: 1,
                            ),
                          ),
                          child: const Icon(
                            Icons.add_task,
                            color: CyberTheme.neonCyan,
                            size: 28,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'CREATE NEW OPERATION',
                                style: CyberTheme.cyberText.copyWith(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Fill in the details below to add a new task to your mission list.',
                                style: CyberTheme.bodyText.copyWith(
                                  color: Colors.white60,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  )
                      .animate()
                      .fadeIn(duration: 400.ms)
                      .slideY(begin: -0.2, end: 0),

                  const SizedBox(height: 24),

                  // Title Input
                  NeonInput(
                    label: 'OPERATION TITLE',
                    hint: 'Enter operation name',
                    controller: _titleController,
                    prefixIcon: Icons.title,
                    validator: (value) {
                      if (value?.trim().isEmpty ?? true) {
                        return 'Title is required';
                      }
                      return null;
                    },
                  )
                      .animate()
                      .fadeIn(delay: 100.ms, duration: 400.ms),

                  const SizedBox(height: 20),

                  // Description Input
                  NeonInput(
                    label: 'DESCRIPTION',
                    hint: 'Enter operation details',
                    controller: _descriptionController,
                    prefixIcon: Icons.description_outlined,
                    maxLines: 4,
                  )
                      .animate()
                      .fadeIn(delay: 200.ms, duration: 400.ms),

                  const SizedBox(height: 24),

                  // Priority Selection
                  Text(
                    'PRIORITY LEVEL',
                    style: CyberTheme.hackerText.copyWith(
                      color: CyberTheme.neonCyan,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  )
                      .animate()
                      .fadeIn(delay: 300.ms, duration: 400.ms),

                  const SizedBox(height: 12),

                  Row(
                    children: [
                      _buildPriorityOption(
                        'LOW',
                        TaskPriority.low,
                        CyberTheme.lowPriorityColor,
                      ),
                      const SizedBox(width: 12),
                      _buildPriorityOption(
                        'MEDIUM',
                        TaskPriority.medium,
                        CyberTheme.mediumPriorityColor,
                      ),
                      const SizedBox(width: 12),
                      _buildPriorityOption(
                        'HIGH',
                        TaskPriority.high,
                        CyberTheme.highPriorityColor,
                      ),
                    ],
                  )
                      .animate()
                      .fadeIn(delay: 350.ms, duration: 400.ms),

                  const SizedBox(height: 24),

                  // Status Selection
                  Text(
                    'INITIAL STATUS',
                    style: CyberTheme.hackerText.copyWith(
                      color: CyberTheme.neonCyan,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  )
                      .animate()
                      .fadeIn(delay: 400.ms, duration: 400.ms),

                  const SizedBox(height: 12),

                  Row(
                    children: [
                      _buildStatusOption(
                        'TO-DO',
                        TaskStatus.todo,
                        CyberTheme.todoColor,
                        Icons.radio_button_unchecked,
                      ),
                      const SizedBox(width: 12),
                      _buildStatusOption(
                        'IN PROGRESS',
                        TaskStatus.inProgress,
                        CyberTheme.inProgressColor,
                        Icons.timelapse,
                      ),
                      const SizedBox(width: 12),
                      _buildStatusOption(
                        'DONE',
                        TaskStatus.done,
                        CyberTheme.doneColor,
                        Icons.check_circle,
                      ),
                    ],
                  )
                      .animate()
                      .fadeIn(delay: 450.ms, duration: 400.ms),

                  const SizedBox(height: 24),

                  // Due Date
                  Text(
                    'DUE DATE',
                    style: CyberTheme.hackerText.copyWith(
                      color: CyberTheme.neonCyan,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  )
                      .animate()
                      .fadeIn(delay: 500.ms, duration: 400.ms),

                  const SizedBox(height: 12),

                  GestureDetector(
                    onTap: _selectDueDate,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 16,
                      ),
                      decoration: BoxDecoration(
                        color: CyberTheme.midGrey.withValues(alpha: 0.5),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: CyberTheme.neonCyan.withValues(alpha: 0.3),
                          width: 1,
                        ),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.calendar_today,
                            color: CyberTheme.neonCyan,
                            size: 20,
                          ),
                          const SizedBox(width: 12),
                          Text(
                            _selectedDueDate != null
                                ? DateFormat('MMM dd, yyyy').format(_selectedDueDate!)
                                : 'Select due date (optional)',
                            style: CyberTheme.bodyText.copyWith(
                              color: _selectedDueDate != null
                                  ? Colors.white
                                  : Colors.white38,
                              fontSize: 14,
                            ),
                          ),
                          const Spacer(),
                          if (_selectedDueDate != null)
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  _selectedDueDate = null;
                                });
                              },
                              child: const Icon(
                                Icons.clear,
                                color: Colors.white54,
                                size: 18,
                              ),
                            ),
                        ],
                      ),
                    ),
                  )
                      .animate()
                      .fadeIn(delay: 550.ms, duration: 400.ms),

                  const SizedBox(height: 24),

                  // Tags
                  Text(
                    'TAGS',
                    style: CyberTheme.hackerText.copyWith(
                      color: CyberTheme.neonCyan,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  )
                      .animate()
                      .fadeIn(delay: 600.ms, duration: 400.ms),

                  const SizedBox(height: 12),

                  Row(
                    children: [
                      Expanded(
                        child: NeonInput(
                          hint: 'Add tag and press +',
                          controller: _tagsController,
                          prefixIcon: Icons.tag,
                          onChanged: (value) {
                            if (value.endsWith(',')) {
                              _addTag();
                            }
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      NeonButton(
                        text: '+',
                        onPressed: _addTag,
                        width: 50,
                        height: 50,
                      ),
                    ],
                  )
                      .animate()
                      .fadeIn(delay: 650.ms, duration: 400.ms),

                  if (_tags.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _tags.map((tag) {
                        return Container(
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
                                '#$tag',
                                style: CyberTheme.hackerText.copyWith(
                                  color: CyberTheme.neonPurple,
                                  fontSize: 12,
                                ),
                              ),
                              const SizedBox(width: 6),
                              GestureDetector(
                                onTap: () => _removeTag(tag),
                                child: const Icon(
                                  Icons.clear,
                                  color: CyberTheme.neonPurple,
                                  size: 14,
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    )
                        .animate()
                        .fadeIn(delay: 700.ms, duration: 400.ms),
                  ],

                  const SizedBox(height: 32),

                  // Save Button
                  NeonButton(
                    text: 'CREATE OPERATION',
                    onPressed: _saveTask,
                    width: double.infinity,
                    height: 56,
                    icon: Icons.save,
                  )
                      .animate()
                      .fadeIn(delay: 750.ms, duration: 400.ms)
                      .slideY(begin: 0.3, end: 0, delay: 750.ms),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPriorityOption(String label, TaskPriority priority, Color color) {
    final isSelected = _selectedPriority == priority;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedPriority = priority;
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: isSelected ? color.withValues(alpha: 0.2) : CyberTheme.midGrey.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: isSelected ? color : color.withValues(alpha: 0.3),
              width: isSelected ? 2 : 1,
            ),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: color.withValues(alpha: 0.4),
                      blurRadius: 10,
                      spreadRadius: 1,
                    ),
                  ]
                : null,
          ),
          child: Column(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: color,
                  boxShadow: [
                    BoxShadow(
                      color: color.withValues(alpha: 0.6),
                      blurRadius: 8,
                      spreadRadius: 1,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Text(
                label,
                style: CyberTheme.hackerText.copyWith(
                  color: isSelected ? color : Colors.white54,
                  fontSize: 12,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatusOption(String label, TaskStatus status, Color color, IconData icon) {
    final isSelected = _selectedStatus == status;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedStatus = status;
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? color.withValues(alpha: 0.2) : CyberTheme.midGrey.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: isSelected ? color : color.withValues(alpha: 0.3),
              width: isSelected ? 2 : 1,
            ),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: color.withValues(alpha: 0.4),
                      blurRadius: 10,
                      spreadRadius: 1,
                    ),
                  ]
                : null,
          ),
          child: Column(
            children: [
              Icon(
                icon,
                color: color,
                size: 20,
              ),
              const SizedBox(height: 6),
              Text(
                label,
                style: CyberTheme.hackerText.copyWith(
                  color: isSelected ? color : Colors.white54,
                  fontSize: 10,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

