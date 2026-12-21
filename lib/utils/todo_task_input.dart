/// Normalizes and validates task names entered in the UI.
abstract final class TodoTaskInput {
  static const maxLength = 120;

  static final _controlCharacters = RegExp(r'[\x00-\x08\x0B\x0C\x0E-\x1F]');

  /// Returns a safe display name, or `null` when [raw] must be rejected.
  static String? sanitize(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty || trimmed.length > maxLength) {
      return null;
    }
    if (_controlCharacters.hasMatch(trimmed)) {
      return null;
    }
    return trimmed;
  }
}