import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'models.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});
  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  final List<Task> _tasks = [];

  void _showAddTaskSheet() {
    String title = "";
    DateTime date = DateTime.now();

    showModalBottomSheet(
      context: context,
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(onChanged: (val) => title = val, decoration: const InputDecoration(labelText: "Task")),
            ElevatedButton(
              child: const Text("Pick Date & Time"),
              onPressed: () async {
                DateTime? pickedDate = await showDatePicker(context: context, initialDate: DateTime.now(), firstDate: DateTime.now(), lastDate: DateTime(2100));
                if (pickedDate == null) return;
                TimeOfDay? pickedTime = await showTimePicker(context: context, initialTime: TimeOfDay.now());
                if (pickedTime == null) return;
                date = DateTime(pickedDate.year, pickedDate.month, pickedDate.day, pickedTime.hour, pickedTime.minute);
              },
            ),
            ElevatedButton(
              child: const Text("Add"),
              onPressed: () {
                if (title.isNotEmpty) {
                  setState(() => _tasks.add(Task(title: title, date: date)));
                  Navigator.pop(ctx);
                }
              },
            )
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemCount: _tasks.length,
        itemBuilder: (ctx, i) => ListTile(
          leading: Checkbox(value: _tasks[i].isDone, onChanged: (v) => setState(() => _tasks[i].isDone = v!)),
          title: Text(_tasks[i].title, style: TextStyle(decoration: _tasks[i].isDone ? TextDecoration.lineThrough : null)),
          subtitle: Text(DateFormat('MMM d, h:mm a').format(_tasks[i].date)),
          trailing: IconButton(icon: const Icon(Icons.delete), onPressed: () => setState(() => _tasks.removeAt(i))),
        ),
      ),
      floatingActionButton: FloatingActionButton(onPressed: _showAddTaskSheet, child: const Icon(Icons.add)),
    );
  }
}
