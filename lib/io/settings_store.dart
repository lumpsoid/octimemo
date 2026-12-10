/// Persistent settings storage: string values by key.
///
/// Knows nothing about what the keys mean; `Settings` parses and writes
/// them. A failed load or save completes with an error.
abstract interface class SettingsStore {
  /// Every stored value by key; empty on first run.
  Future<Map<String, String>> load();

  /// Stores [values], replacing those with the same keys, in one
  /// transaction.
  Future<void> save(Map<String, String> values);
}
