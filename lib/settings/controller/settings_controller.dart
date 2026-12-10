import 'package:flutter/foundation.dart';
import 'package:logging/logging.dart';
import 'package:octimemo/io/settings_store.dart';
import 'package:octimemo/settings/controller/settings_outcome.dart';
import 'package:octimemo/settings/models/models.dart';

/// Holds the app's [Settings] and saves changes to them.
///
/// A change shows only after it is saved; a failed save leaves the settings
/// as they were. Changes run one after another, each on the settings the
/// previous one left, so two quick taps never undo each other.
///
/// Created and disposed by the app widget, above every page.
final class SettingsController {
  SettingsController({required SettingsStore store, required Settings initial})
      : _store = store,
        _state = ValueNotifier(initial);

  final SettingsStore _store;

  static final _log = Logger('SettingsController');

  /// The stored settings, or the defaults when they can't be read: a
  /// broken settings file must not keep the notes from opening.
  static Future<Settings> load(SettingsStore store) async {
    try {
      return Settings.fromStored(await store.load());
    } on Exception catch (error, stack) {
      _log.severe('Loading settings failed, using defaults', error, stack);
      return const Settings();
    }
  }

  final ValueNotifier<Settings> _state;

  ValueListenable<Settings> get state => _state;

  var _disposed = false;

  /// The running or last change.
  Future<void> _last = Future.value();

  /// Applies [edit] to the settings as the previous change left them and
  /// saves the result.
  Future<SettingsOutcome> change(Settings Function(Settings) edit) {
    final result = _last.then((_) => _apply(edit));
    _last = result;
    return result;
  }

  Future<SettingsOutcome> _apply(Settings Function(Settings) edit) async {
    final current = _state.value;
    final next = edit(current);
    if (next == current) return const SettingsSaved();
    try {
      await _store.save(next.toStored());
    } on Exception catch (error, stack) {
      _log.severe('Saving settings failed', error, stack);
      return const SettingsSaveFailed();
    }
    if (!_disposed) _state.value = next;
    return const SettingsSaved();
  }

  void dispose() {
    _disposed = true;
    _state.dispose();
  }
}
