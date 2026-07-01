import 'dart:io';
import 'models/task.dart';
import 'models/urgent_task.dart';
import 'repository/repository.dart';
import 'package:task_manager/task_storage.dart';



class TaskManagerCLI {
  final Repository<Task> repository = Repository<Task>();

  void start() {
    while (true) {
      print('\n=== Gestionnaire de tâches ===');
      print('1. Ajouter une tâche');
      print('2. Lister les tâches');
      print('3. Marquer une tâche comme terminée');
      print('4. Supprimer une tâche');
      print('5. Quitter');
      stdout.write('Choix: ');
      final choice = stdin.readLineSync();

      switch (choice) {
        case '1':
          _addTask();
          break;
        case '2':
          _listTasks();
          break;
        case '3':
          _markDone();
          break;
        case '4':
          _deleteTask();
          break;
        case '5':
          exit(0);
        default:
          print('Choix invalide.');
      }
    }
  }

  void _addTask() {
    stdout.write('Titre: ');
    final title = stdin.readLineSync() ?? '';
    stdout.write('Priorité (low/medium/high): ');
    final priority = stdin.readLineSync() ?? 'low';

    Task task;
    if (priority == 'high') {
      task = UrgentTask(title);
    } else {
      task = SimpleTask(title, priority);
    }
    repository.add(task);
    print('Tâche ajoutée: $title');
  }

  void _listTasks() {
    final tasks = repository.all;
    if (tasks.isEmpty) {
      print('Aucune tâche.');
      return;
    }
    for (var i = 0; i < tasks.length; i++) {
      print('${i + 1}. ${tasks[i]}');
    }
  }

  void _markDone() {
    stdout.write('Numéro de la tâche à terminer: ');
    final index = int.tryParse(stdin.readLineSync() ?? '');
    if (index == null || index < 1 || index > repository.all.length) {
      print('Indice invalide.');
      return;
    }
    repository.all[index - 1].markDone();
    print('Tâche terminée.');
  }

  void _deleteTask() {
    stdout.write('Numéro de la tâche à supprimer: ');
    final index = int.tryParse(stdin.readLineSync() ?? '');
    if (index == null || index < 1 || index > repository.all.length) {
      print('Indice invalide.');
      return;
    }
    repository.remove(repository.all[index - 1]);
    print('Tâche supprimée.');
  }
}
