import 'package:flutter/material.dart';
import '../models/task_model.dart';
import '../services/task_service.dart';

class TaskController extends ChangeNotifier {
  final TaskService _service = TaskService();
  List<TaskModel> tasks = [];
  bool isLoading = false;

  Future<void> loadTasks() async {
    isLoading = true;
    notifyListeners();
    tasks = await _service.fetchTasks();
    isLoading = false;
    notifyListeners();
  }
}