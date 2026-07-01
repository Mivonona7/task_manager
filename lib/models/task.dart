abstract class Task {
  String title;
  String priority;
  bool isDone = false;

  Task(this.title, this.priority);

  void markDone() => isDone = true;

  @override
  String toString() => '$title [${priority}] ${isDone ? "(terminée)" : ""}';
}

class SimpleTask extends Task {
  SimpleTask(String title, String priority) : super(title, priority);
}
