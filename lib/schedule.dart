import 'package:flutter/material.dart';

class ScheduleScreen extends StatelessWidget {
  const ScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Column(
        children: const [
          TabBar(tabs: [Tab(text: "Today"), Tab(text: "Upcoming")], labelColor: Colors.blue),
          Expanded(
            child: TabBarView(children: [
              Center(child: Text("Today's Schedule")),
              Center(child: Text("Future Events")),
            ]),
          ),
        ],
      ),
    );
  }
}
