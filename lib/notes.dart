import 'package:flutter/material.dart';

class NotesScreen extends StatelessWidget {
  const NotesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      padding: const EdgeInsets.all(10),
      children: List.generate(6, (index) => Card(
        color: Colors.blueGrey[50],
        child: Center(child: Text("Note #${index + 1}")),
      )),
    );
  }
}
