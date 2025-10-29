import 'package:flutter/foundation.dart';
import '../model/todo_model.dart';
import '../services/todo_service.dart';

class TodoProvider extends ChangeNotifier {
  List<TodoModel> _todos = [];
  bool _isLoading = false;
  String? _error;

  List<TodoModel> get todos => _todos;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Load all todos
  Future<void> loadTodos() async {
    _setLoading(true);
    try {
      _todos = await TodoService.getTodos();
      _error = null;
    } catch (e) {
      _error = e.toString();
    } finally {
      _setLoading(false);
    }
  }

  // Add new todo
  Future<void> addTodo({
    required String title,
    String? description,
  }) async {
    try {
      final newTodo = await TodoService.addTodo(
        title: title,
        description: description,
      );
      _todos.insert(0, newTodo);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  // Toggle todo completion
  Future<void> toggleTodo(String id) async {
    try {
      final todoIndex = _todos.indexWhere((todo) => todo.id == id);
      if (todoIndex != -1) {
        final todo = _todos[todoIndex];
        final updatedTodo = await TodoService.toggleTodo(id, !todo.isCompleted);
        _todos[todoIndex] = updatedTodo;
        notifyListeners();
      }
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  // Delete todo
  Future<void> deleteTodo(String id) async {
    try {
      await TodoService.deleteTodo(id);
      _todos.removeWhere((todo) => todo.id == id);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }
}
