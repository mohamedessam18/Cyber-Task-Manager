import 'package:flutter/material.dart';
import '../themes/cyber_theme.dart';

enum TaskStatus { todo, inProgress, done }

enum TaskPriority { low, medium, high }

class Task {
  final String id;
  String title;
  String description;
  TaskStatus status;
  TaskPriority priority;
  DateTime createdAt;
  DateTime? dueDate;
  List<String> tags;

  Task({
    required this.id,
    required this.title,
    this.description = '',
    this.status = TaskStatus.todo,
    this.priority = TaskPriority.medium,
    required this.createdAt,
    this.dueDate,
    this.tags = const [],
  });

  // Copy with method for updates
  Task copyWith({
    String? title,
    String? description,
    TaskStatus? status,
    TaskPriority? priority,
    DateTime? dueDate,
    List<String>? tags,
  }) {
    return Task(
      id: id,
      title: title ?? this.title,
      description: description ?? this.description,
      status: status ?? this.status,
      priority: priority ?? this.priority,
      createdAt: createdAt,
      dueDate: dueDate ?? this.dueDate,
      tags: tags ?? this.tags,
    );
  }

  // Get status color
  Color get statusColor {
    switch (status) {
      case TaskStatus.todo:
        return CyberTheme.todoColor;
      case TaskStatus.inProgress:
        return CyberTheme.inProgressColor;
      case TaskStatus.done:
        return CyberTheme.doneColor;
    }
  }

  // Get priority color
  Color get priorityColor {
    switch (priority) {
      case TaskPriority.low:
        return CyberTheme.lowPriorityColor;
      case TaskPriority.medium:
        return CyberTheme.mediumPriorityColor;
      case TaskPriority.high:
        return CyberTheme.highPriorityColor;
    }
  }

  // Get status label
  String get statusLabel {
    switch (status) {
      case TaskStatus.todo:
        return 'TO-DO';
      case TaskStatus.inProgress:
        return 'IN PROGRESS';
      case TaskStatus.done:
        return 'DONE';
    }
  }

  // Get priority label
  String get priorityLabel {
    switch (priority) {
      case TaskPriority.low:
        return 'LOW';
      case TaskPriority.medium:
        return 'MEDIUM';
      case TaskPriority.high:
        return 'HIGH';
    }
  }

  // Get status icon
  IconData get statusIcon {
    switch (status) {
      case TaskStatus.todo:
        return Icons.radio_button_unchecked;
      case TaskStatus.inProgress:
        return Icons.timelapse;
      case TaskStatus.done:
        return Icons.check_circle;
    }
  }

  // Sample tasks for mock data
  static List<Task> get sampleTasks {
    return [
      Task(
        id: '1',
        title: 'Bypass Firewall',
        description: 'Analyze network security and find vulnerabilities in the main firewall.',
        status: TaskStatus.inProgress,
        priority: TaskPriority.high,
        createdAt: DateTime.now().subtract(const Duration(days: 2)),
        dueDate: DateTime.now().add(const Duration(days: 1)),
        tags: ['security', 'network', 'urgent'],
      ),
      Task(
        id: '2',
        title: 'Decrypt Data Files',
        description: 'Use quantum algorithms to decrypt the encrypted data packets.',
        status: TaskStatus.todo,
        priority: TaskPriority.high,
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
        dueDate: DateTime.now().add(const Duration(days: 2)),
        tags: ['crypto', 'data', 'quantum'],
      ),
      Task(
        id: '3',
        title: 'Update Neural Network',
        description: 'Train the AI model with new dataset for better pattern recognition.',
        status: TaskStatus.done,
        priority: TaskPriority.medium,
        createdAt: DateTime.now().subtract(const Duration(days: 5)),
        dueDate: DateTime.now().subtract(const Duration(days: 1)),
        tags: ['ai', 'ml', 'neural'],
      ),
      Task(
        id: '4',
        title: 'Scan for Viruses',
        description: 'Run deep system scan to detect and remove malware.',
        status: TaskStatus.todo,
        priority: TaskPriority.low,
        createdAt: DateTime.now(),
        dueDate: DateTime.now().add(const Duration(days: 7)),
        tags: ['security', 'maintenance'],
      ),
      Task(
        id: '5',
        title: 'Optimize Code',
        description: 'Refactor the main algorithm for better performance.',
        status: TaskStatus.inProgress,
        priority: TaskPriority.medium,
        createdAt: DateTime.now().subtract(const Duration(days: 3)),
        dueDate: DateTime.now().add(const Duration(days: 3)),
        tags: ['code', 'optimization'],
      ),
      Task(
        id: '6',
        title: 'Backup Database',
        description: 'Create encrypted backup of all critical databases.',
        status: TaskStatus.done,
        priority: TaskPriority.high,
        createdAt: DateTime.now().subtract(const Duration(days: 7)),
        dueDate: DateTime.now().subtract(const Duration(days: 2)),
        tags: ['backup', 'database', 'critical'],
      ),
      Task(
        id: '7',
        title: 'Penetration Testing',
        description: 'Conduct authorized penetration testing on the new server.',
        status: TaskStatus.todo,
        priority: TaskPriority.high,
        createdAt: DateTime.now().subtract(const Duration(hours: 12)),
        dueDate: DateTime.now().add(const Duration(days: 5)),
        tags: ['security', 'testing', 'pentest'],
      ),
    ];
  }
}
