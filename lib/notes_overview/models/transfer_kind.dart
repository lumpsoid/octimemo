/// Which way notes move on the transfer page.
enum TransferKind {
  /// Every note out to a backup file.
  export,

  /// The notes of a backup file in, next to the stored ones.
  import,
}
