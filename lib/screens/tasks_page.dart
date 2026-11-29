import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../models/task.dart';
import 'month.dart';

class TasksPage extends StatefulWidget {
  const TasksPage({Key? key}) : super(key: key);

  @override
  State<TasksPage> createState() => _TasksPageState();
}

class _TasksPageState extends State<TasksPage> {
  double? _deviceHeight, _deviceWidth;
  Box? _box;

  @override
  Widget build(BuildContext context) {
    _deviceHeight = MediaQuery.of(context).size.height;
    _deviceWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: _deviceHeight! * 0.1,
        title: const Text("My Daily Planner"),
      ),
      body: _tasksWidget(),
      floatingActionButton: FloatingActionButton(
        onPressed: displayTaskPop,
        child: Icon(Icons.add),
      ),
    );
  }
  String ordinal(int d){
    if(d >= 11 && d <= 13)return '${d}th';
    switch(d % 10){
      case 1: return '${d}st';
      case 2: return '${d}nd';
      case 3: return '${d}rd';
      default: return '${d}th';
    }
  }

  String formatTime(DateTime t){
    final h = t.hour % 12 == 0 ? 12 : t.hour % 12;
    final m = t.minute.toString().padLeft(2, '0');
    final ampm = t.hour >= 12 ? 'PM' : 'AM';
    return '$h:$m $ampm';
  }

  Widget _todoList() {
    List tasks = _box!.values.toList();
    List fullMonth = months().values.toList();
    if (tasks.isEmpty){
      return const Center(child: Text("There are no tasks yet. Tap + to add one!"));
    }
    return ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (BuildContext context, int index) {
          var task = Task.fromMap(tasks[index]);
          return Card(
            clipBehavior: Clip.antiAlias,
            margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: ListTile(
            title: Text(
              task.todo,
              style: TextStyle(
                  decoration: task.done ? TextDecoration.lineThrough : null),
            ),
            subtitle: Text(
            "${ordinal(task.timeStamp.day)} ${fullMonth.elementAt(task.timeStamp.month - 1)}, ${task.timeStamp.year} ${formatTime(task.timeStamp)}"
            "${task.due != null ? '\nDue: ${ordinal(task.due!.day)} ${fullMonth[task.due!.month - 1]}' : ''}",
              style: TextStyle(
                decoration: task.done ? TextDecoration.lineThrough : null
              ),
            ),

            trailing: task.done
                ? Icon(
                    Icons.check_box_outlined,
                    color: Colors.green,
                  )
                : Icon(Icons.check_box_outline_blank),
            onTap: () {
              task.done = !task.done;
              _box!.putAt(index, task.toMap());
              setState(() {});
            },
            onLongPress: () {
              showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return AlertDialog(
                      title: Text("Delete Task?"),
                      content: SingleChildScrollView(
                        child: Text("Would you like to delete this task?"),
                      ),
                      actions: [
                        TextButton(
                            onPressed: () {
                              _box!.deleteAt(index);
                              setState(() {});
                              Navigator.pop(context, "Yes");
                            },
                            child: const Text("Yes")),
                        TextButton(
                            onPressed: () {
                              Navigator.pop(context, "No");
                            },
                            child: const Text("No")),
                      ],
                    );
                  });
            },
          ));
        });
  }

  Widget _tasksWidget() {
    return FutureBuilder(
        future: Hive.openBox("tasks"),
        builder: (BuildContext context, AsyncSnapshot snapshot) {
          if (snapshot.hasData) {
            _box = snapshot.data;
            return _todoList();
          } else {
            return Center(child: const CircularProgressIndicator());
          }
        });
  }
  void displayTaskPop() {
    final controller = TextEditingController(); // reads what the user types
    DateTime? due; // the chosen due date (empty until picked)

    showDialog(
      context: context,
      builder: (ctx) {
        // StatefulBuilder lets the dialog redraw itself (to show the picked date)
        return StatefulBuilder(
          builder: (ctx, setDialogState) {
            return AlertDialog(
              title: const Text("Add a ToDo"),
              content: Column(
                mainAxisSize: MainAxisSize.min, // only as tall as its content
                children: [
                  TextField(
                    controller: controller,
                    autofocus: true,
                    decoration: const InputDecoration(
                      hintText: "Enter a Task: ",
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          due == null
                              ? "No due date"
                              : "Due: ${ordinal(due!.day)} ${months()[due!.month]}, ${due!.year}",
                        ),
                      ),
                      TextButton(
                        onPressed: () async {
                          final now = DateTime.now();
                          final picked = await showDatePicker(
                            context: ctx,
                            initialDate: now,
                            firstDate: now,
                            lastDate: DateTime(2100),
                          );
                          if (picked != null) {
                            setDialogState(() {
                              due = picked;
                            });
                          }
                        },
                        child: const Text("Pick date"),
                      ),
                    ],
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text("Cancel"),
                ),
                TextButton(
                  onPressed: () {
                    final text = controller.text.trim();
                    if (text.isNotEmpty) {
                      final task = Task(
                        todo: text,
                        timeStamp: DateTime.now(),
                        due: due,
                        done: false,
                      );
                      _box!.add(task.toMap());
                      setState(() {});
                    }
                    Navigator.pop(ctx);
                  },
                  child: const Text("Add"),
                ),
              ],
            );
          },
        );
      },
    );
  }
}
