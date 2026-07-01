import 'package:test/test.dart';
import 'package:task_manager/models/task.dart';

void main() {
  group('Task', () {
    test('marquer comme terminée', () {
      final task = SimpleTask('Apprendre Dart', 'medium');
      task.markDone();
      expect(task.isDone, true);
    });

    test('toString affiche correctement', () {
      final task = SimpleTask('Apprendre Dart', 'medium');
      expect(task.toString(), contains('Apprendre Dart'));
    });
  });
}
