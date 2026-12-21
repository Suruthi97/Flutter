import 'package:flutter_test/flutter_test.dart';
import 'package:trying_flutter/utils/todo_task_input.dart';

void main() {
  group('TodoTaskInput', () {
    test('sanitize trims and accepts normal text', () {
      expect(TodoTaskInput.sanitize('  Buy milk  '), 'Buy milk');
    });

    test('sanitize rejects empty and whitespace-only input', () {
      expect(TodoTaskInput.sanitize(''), isNull);
      expect(TodoTaskInput.sanitize('   '), isNull);
    });

    test('sanitize rejects names over maxLength', () {
      final long = 'a' * (TodoTaskInput.maxLength + 1);
      expect(TodoTaskInput.sanitize(long), isNull);
    });

    test('sanitize rejects control characters', () {
      expect(TodoTaskInput.sanitize('bad\u0007name'), isNull);
    });
  });
}