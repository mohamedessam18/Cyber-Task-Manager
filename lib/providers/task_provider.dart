import 'package:flutter/material.dart';
import '../models/task_model.dart';

class TaskProvider extends ChangeNotifier {
  List<Task> _tasks = [];

  TaskProvider() {
    // Initialize with sample data
    _tasks = List.from(Task.sampleTasks);
  }

  // Getters
  List<Task> get tasks => List.unmodifiable(_tasks);

  List<Task> get tasksByTodo => _tasks.where((t) => t.status == TaskStatus.todo).toList();
  List<Task> get tasksByInProgress => _tasks.where((t) => t.status == TaskStatus.inProgress).toList();
  List<Task> get tasksByDone => _tasks.where((t) => t.status == TaskStatus.done).toList();

  List<Task> get highPriorityTasks => _tasks.where((t) => t.priority == TaskPriority.high).toList();
  List<Task> get mediumPriorityTasks => _tasks.where((t) => t.priority == TaskPriority.medium).toList();
  List<Task> get lowPriorityTasks => _tasks.where((t) => t.priority == TaskPriority.low).toList();

  // Statistics
  int get totalTasks => _tasks.length;
  int get todoCount => tasksByTodo.length;
  int get inProgressCount => tasksByInProgress.length;
  int get doneCount => tasksByDone.length;
  int get highPriorityCount => highPriorityTasks.length;

  double get completionPercentage {
    if (_tasks.isEmpty) return 0.0;
    return (doneCount / _tasks.length) * 100;
  }

  // Add task
  void addTask(Task task) {
    _tasks.add(task);
    notifyListeners();
  }

  // Update task
  void updateTask(String id, Task updatedTask) {
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index != -1) {
      _tasks[index] = updatedTask;
      notifyListeners();
    }
  }

  // Delete task
  void deleteTask(String id) {
    _tasks.removeWhere((t) => t.id == id);
    notifyListeners();
  }

  // Change task status
  void changeTaskStatus(String id, TaskStatus newStatus) {
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index != -1) {
      _tasks[index] = _tasks[index].copyWith(status: newStatus);
      notifyListeners();
    }
  }

  // Toggle task status (cycle through statuses)
  void toggleTaskStatus(String id) {
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index != -1) {
      final currentStatus = _tasks[index].status;
      TaskStatus newStatus;
      switch (currentStatus) {
        case TaskStatus.todo:
          newStatus = TaskStatus.inProgress;
          break;
        case TaskStatus.inProgress:
          newStatus = TaskStatus.done;
          break;
        case TaskStatus.done:
          newStatus = TaskStatus.todo;
          break;
      }
      _tasks[index] = _tasks[index].copyWith(status: newStatus);
      notifyListeners();
    }
  }

  // Get tasks by status
  List<Task> getTasksByStatus(TaskStatus status) {
    return _tasks.where((t) => t.status == status).toList();
  }

  // Get tasks by priority
  List<Task> getTasksByPriority(TaskPriority priority) {
    return _tasks.where((t) => t.priority == priority).toList();
  }

  // Search tasks
  List<Task> searchTasks(String query) {
    final lowerQuery = query.toLowerCase();
    return _tasks.where((t) {
      return t.title.toLowerCase().contains(lowerQuery) ||
          t.description.toLowerCase().contains(lowerQuery) ||
          t.tags.any((tag) => tag.toLowerCase().contains(lowerQuery));
    }).toList();
  }

  // Clear all tasks (for testing)
  void clearAllTasks() {
    _tasks.clear();
    notifyListeners();
  }

  // Reset to sample data
  void resetToSampleData() {
    _tasks = List.from(Task.sampleTasks);
    notifyListeners();
  }
}
