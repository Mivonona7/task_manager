import 'dart:io';
import 'dart:convert';
import 'models/task.dart';

class TaskStorage {
  final String filePath = 'tasks.json';

  void save(List<Task> tasks) {
    final jsonData = tasks.map((t) => {
      'title': t.title,
      'priority': t.priority,
      'isDone': t.isDone,
    }).toList();
    File(filePath).writeAsStringSync(jsonEncode(jsonData));
  }

  List<Task> load() {
    if (!File(filePath).existsSync()) return [];
    final data = jsonDecode(File(filePath).readAsStringSync()) as List;
    return data.map((e) => SimpleTask(e['title'], e['priority'])..isDone = e['isDone']).toList();
  }
}
