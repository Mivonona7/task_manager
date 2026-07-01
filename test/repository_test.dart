import 'package:test/test.dart';
import 'package:task_manager/repository/repository.dart';
import 'package:task_manager/models/task.dart';

void main() {
  group('Repository', () {
    test('ajout d\'une tâche', () {
      final repo = Repository<Task>();
      final task = SimpleTask('Test', 'low');
      repo.add(task);
      expect(repo.all.contains(task), true);
    });

    test('suppression d\'une tâche', () {
      final repo = Repository<Task>();
      final task = SimpleTask('Test', 'low');
      repo.add(task);
      repo.remove(task);
      expect(repo.all.contains(task), false);
    });
  });
}
