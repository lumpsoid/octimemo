/// Whether a note just saved shows in the list.
sealed class SaveVisibility {
  const SaveVisibility();
}

/// The active filters (if any) match it: it shows.
final class SavedShown extends SaveVisibility {
  const SavedShown();
}

/// Search or the date filter hides it: without a word it would look lost.
final class SavedHidden extends SaveVisibility {
  const SavedHidden();
}
