import 'package:supabase_flutter/supabase_flutter.dart';
import '../model/todo_model.dart';
import '../../../core/config/supabase_config.dart';

class TodoService {
  static final SupabaseClient _client = SupabaseConfig.client;

  // Get all todos
  static Future<List<TodoModel>> getTodos() async {
    try {
      final response = await _client
          .from('todos')
          .select('*')
          .order('created_at', ascending: false);
      
      return (response as List)
          .map((json) => TodoModel.fromJson(json))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch todos: $e');
    }
  }

  // Add new todo
  static Future<TodoModel> addTodo({
    required String title,
    String? description,
  }) async {
    try {
      final now = DateTime.now();
      final response = await _client
          .from('todos')
          .insert({
            'title': title,
            'description': description,
            'is_completed': false,
            'created_at': now.toIso8601String(),
            'updated_at': now.toIso8601String(),
          })
          .select()
          .single();
      
      return TodoModel.fromJson(response);
    } catch (e) {
      throw Exception('Failed to add todo: $e');
    }
  }

  // Update todo
  static Future<TodoModel> updateTodo(TodoModel todo) async {
    try {
      final response = await _client
          .from('todos')
          .update({
            'title': todo.title,
            'description': todo.description,
            'is_completed': todo.isCompleted,
            'updated_at': DateTime.now().toIso8601String(),
          })
          .eq('id', todo.id)
          .select()
          .single();
      
      return TodoModel.fromJson(response);
    } catch (e) {
      throw Exception('Failed to update todo: $e');
    }
  }

  // Delete todo
  static Future<void> deleteTodo(String id) async {
    try {
      await _client
          .from('todos')
          .delete()
          .eq('id', id);
    } catch (e) {
      throw Exception('Failed to delete todo: $e');
    }
  }

  // Toggle todo completion
  static Future<TodoModel> toggleTodo(String id, bool isCompleted) async {
    try {
      final response = await _client
          .from('todos')
          .update({
            'is_completed': isCompleted,
            'updated_at': DateTime.now().toIso8601String(),
          })
          .eq('id', id)
          .select()
          .single();
      
      return TodoModel.fromJson(response);
    } catch (e) {
      throw Exception('Failed to toggle todo: $e');
    }
  }
}
