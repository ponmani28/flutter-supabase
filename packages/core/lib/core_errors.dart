class CoreError implements Exception {
  const CoreError(this.message);

  final String message;

  @override
  String toString() => 'CoreError: $message';
}
