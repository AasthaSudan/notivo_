import 'package:flutter/material.dart';
import 'tasks.dart';
import 'schedule.dart';
import 'notes.dart';

void main() =>
    runApp(const MaterialApp(home: MainNavigation(), debugShowCheckedModeBanner: false,));

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;
  final List<Widget> _screens = [const TasksScreen(), const ScheduleScreen(), const NotesScreen()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Notivo")),
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.task_alt), label: "Tasks"),
          BottomNavigationBarItem(icon: Icon(Icons.event), label: "Schedule"),
          BottomNavigationBarItem(icon: Icon(Icons.edit_note), label: "Notes"),
        ],
      ),
    );
  }
}
