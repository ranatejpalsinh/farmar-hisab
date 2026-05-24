/// Application environment identifiers.
enum Environment {
  dev,
  staging,
  prod;

  /// Parses environment from dart-define string.
  static Environment fromString(String value) {
    return Environment.values.firstWhere(
      (env) => env.name == value.toLowerCase(),
      orElse: () => Environment.dev,
    );
  }
}
