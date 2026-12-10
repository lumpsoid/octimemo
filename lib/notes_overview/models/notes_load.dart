import 'package:equatable/equatable.dart';

/// How far loading the notes has got. The newest notes load first and show
/// at once; the older ones load behind them.
sealed class NotesLoad extends Equatable {
  const NotesLoad();

  @override
  List<Object?> get props => [];
}

/// Nothing loaded yet.
final class LoadingNotes extends NotesLoad {
  const LoadingNotes();
}

/// The newest notes failed to load: there is nothing to show.
final class LoadFailed extends NotesLoad {
  const LoadFailed();
}

/// The newest notes are shown; the notes with ids below [olderThan] are
/// loading.
final class LoadingOlder extends NotesLoad {
  const LoadingOlder(this.olderThan);

  final int olderThan;

  @override
  List<Object?> get props => [olderThan];
}

/// The newest notes are shown; the notes with ids below [olderThan] failed
/// to load and can be tried again.
final class OlderFailed extends NotesLoad {
  const OlderFailed(this.olderThan);

  final int olderThan;

  @override
  List<Object?> get props => [olderThan];
}

/// Every note is loaded.
final class AllLoaded extends NotesLoad {
  const AllLoaded();
}
