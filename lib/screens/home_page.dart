import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todo_app/screens/add_task.dart';
import 'package:todo_app/screens/task_detail.dart';
import 'package:todo_app/screens/todo_model.dart';
import 'package:todo_app/task_controller.dart';
class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}
class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  TaskController taskController = Get.put(TaskController());
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    taskController.showTodo();
  }
  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
  Widget taskCard(TodoModel todo) => Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.95),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.pinkAccent.withOpacity(0.08),
            blurRadius: 15,
            spreadRadius: 2,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: ListTile(
        onTap: () => Get.to(TaskDetail(todo: todo)),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 12,
        ),
        leading: Container(
          height: 35,
          width: 35,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFFF8FB1), Color(0xFF7AD7FF)],
            ),
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: Colors.pinkAccent.withOpacity(0.2),
                blurRadius: 8,
                offset: Offset(0, 4),
              ),
            ],
          ),
        ),
        title: Text(
          todo.message ?? "",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: todo.isComplete ? Colors.black : Colors.black,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(
            todo.dateTime ?? "",
            style: TextStyle(color: Colors.grey.shade700, fontSize: 13),
          ),
        ),
        trailing: todo.isComplete
            ? Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  GestureDetector(
                    onTap: () {
                      Get.defaultDialog(
                        title: "Delete Task",
                        middleText: "This task will be permanently deleted.",
                        backgroundColor: Colors.white,
                        radius: 20,
                        textCancel: "Cancel",
                        textConfirm: "Delete",
                        cancelTextColor: Colors.black,
                        confirmTextColor: Colors.white,
                        buttonColor: Colors.red,
                        onConfirm: () async {
                          await taskController.deleteTodo(todo);
                          Get.back();
                        },
                      );
                    },
                    child: Icon(Icons.delete, color: Colors.red),
                  ),
                  SizedBox(width: 18),
                  GestureDetector(
                    onTap: () {
                      Get.defaultDialog(
                        title: "Mark as Uncompleted",
                        middleText: "Move task back to pending list?",
                        backgroundColor: Colors.white,
                        radius: 25,
                        textCancel: "Cancel",
                        textConfirm: "Move Back",
                        confirmTextColor: Colors.white,
                        buttonColor: Colors.orangeAccent,
                        onConfirm: () async {
                          todo.isComplete = false;
                          await taskController.updateTodo();
                          Get.back();
                          Get.snackbar(
                            "Updated",
                            "Task moved to pending list",
                            backgroundColor: Colors.blue[100],
                            colorText: Colors.black,
                            duration: Duration(seconds: 1),
                          );
                        },
                      );
                    },
                    child: Icon(
                      Icons.check_circle,
                      color: Colors.blue,
                      size: 28,
                    ),
                  ),
                ],
              )
            : Obx(
                () => Checkbox(
                  value: taskController.selected.contains(todo),
                  activeColor: Colors.pinkAccent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                  onChanged: (value) {
                    if (taskController.selected.contains(todo)) {
                      taskController.selected.remove(todo);
                    } else {
                      taskController.selected.add(todo);
                    }
                  },
                ),
              ),
      ),
    );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black87,
        elevation: 0,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFFFB6D5), Color(0xFFB5E8FF)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        title: Padding(
          padding: const EdgeInsets.only(left: 16.0),
          child: Text(
            "TODO TASK",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
        ),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          labelStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          unselectedLabelColor: Colors.black54,
          tabs: [
            Tab(text: "All"),
            Tab(text: "Completed"),
          ],
        ),
        actions: [
          Obx(
            () => Padding(
              padding: const EdgeInsets.only(right: 10),
              child: taskController.selected.isNotEmpty
                  ? ElevatedButton(
                      onPressed: () {
                        taskController.completeSelectedTodos();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.black,
                        minimumSize: Size(90, 38),
                        elevation: 3,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      child: Text(
                        "Complete",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    )
                  : SizedBox.shrink(),
            ),
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFEEF5), Color(0xFFEAF9FF)],

            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Obx(
          () => TabBarView(
            controller: _tabController,
            children: [
              ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: taskController.unCompleteList.length,
                itemBuilder: (context, index) {
                  final todo = taskController.unCompleteList[index];
                  return taskCard(todo);
                },
              ),
              ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: taskController.completeList.length,
                itemBuilder: (context, index) {
                  final todo = taskController.completeList[index];
                  return taskCard(todo);
                },
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 16.0,right: 16),
        child: FloatingActionButton(
          backgroundColor: Colors.white,
          elevation: 6,
          child: ShaderMask(
            shaderCallback: (bounds) {
              return LinearGradient(
                colors: [Colors.pinkAccent, Colors.cyan],
              ).createShader(bounds);
            },
            child: Icon(Icons.add, color: Colors.white, size: 30),
          ),
          onPressed: () {
            Get.to(AddTask());
          },
        ),
      ),
    );
  }
}
