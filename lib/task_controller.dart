import 'dart:convert';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:todo_app/screens/todo_model.dart';

class TaskController extends GetxController {
  RxList<TodoModel> selected = <TodoModel>[].obs;
  RxList<TodoModel> unCompleteList = <TodoModel>[].obs;
  RxList<TodoModel> completeList = <TodoModel>[].obs;

  Future<void> addTodo(TodoModel todo) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> todos = prefs.getStringList('todos') ?? [];
    todos.add(jsonEncode(todo.toJson()));
    await prefs.setStringList('todos', todos);
    await showTodo();
    Get.back();
    Get.snackbar(
      "Task Added",
      "Task Added Successfully",
      duration: Duration(seconds: 1),
    );
  }
  Future<void> showTodo() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> todos = prefs.getStringList('todos') ?? [];
    List<TodoModel> allTodos = todos.map((e) {
      return TodoModel.fromJson(jsonDecode(e));
    }).toList();
    completeList.value = allTodos.where((todo) {
      return todo.isComplete == true;
    }).toList();
    unCompleteList.value = allTodos.where((todo) {
      return todo.isComplete != true;
    }).toList();
  }
  Future<void> completeSelectedTodos() async {
    for (var todo in selected) {
      todo.isComplete = true;
    }
    selected.clear();
    await updateTodo();
  }
  Future<void> updateTodo() async {
    final prefs = await SharedPreferences.getInstance();
    List<TodoModel> allTodos = [...unCompleteList, ...completeList];
    List<String> updatedTodos = allTodos.map((e) {
      return jsonEncode(e.toJson());
    }).toList();
    await prefs.setStringList('todos', updatedTodos);
    await showTodo();
  }
  Future<void> deleteTodo(TodoModel todo) async {
    unCompleteList.remove(todo);
    completeList.remove(todo);
    await updateTodo();
  }
}
