/// What a `SettingsController.change` ended in, for the page to tell the
/// user.
sealed class SettingsOutcome {
  const SettingsOutcome();
}

/// The change is saved and shown (or there was nothing to change).
final class SettingsSaved extends SettingsOutcome {
  const SettingsSaved();
}

/// Saving failed; the settings are as they were.
final class SettingsSaveFailed extends SettingsOutcome {
  const SettingsSaveFailed();
}
