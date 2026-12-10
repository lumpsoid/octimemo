import 'package:equatable/equatable.dart';

class Note extends Equatable {
  const Note({
    required this.id,
    required this.body,
    required this.dateCreated,
    required this.dateModified,
  });

  /// A new note written at [now]; its id is [now] in microseconds.
  Note.create({required String body, required DateTime now})
      : this(
          id: now.microsecondsSinceEpoch,
          body: body,
          dateCreated: now.microsecondsSinceEpoch,
          dateModified: now.microsecondsSinceEpoch,
        );

  Note.fromDb(Map<String, dynamic> map)
      : this(
          id: map['id'] as int,
          body: map['body'] as String,
          dateCreated: map['date_created'] as int,
          dateModified: map['date_modified'] as int,
        );

  /// The unique identifier of the note, time-based (see [Note.create]).
  final int id;

  /// The text content of the note.
  final String body;

  /// The date the note was created in microseconds since epoch.
  final int dateCreated;

  /// The date the note was last time modified in microseconds since epoch.
  final int dateModified;

  Map<String, dynamic> toDb() {
    return {
      'id': id,
      'body': body,
      'date_created': dateCreated,
      'date_modified': dateModified,
    };
  }

  DateTime getDateCreated() {
    return DateTime.fromMicrosecondsSinceEpoch(dateCreated);
  }

  String getDateCreatedFormatted() {
    final noteTimeCreated = DateTime.fromMicrosecondsSinceEpoch(dateCreated);
    return '${noteTimeCreated.year}-${noteTimeCreated.month}-${noteTimeCreated.day} ${noteTimeCreated.hour}:${noteTimeCreated.minute}';
  }

  /// This note under a fresh id taken from [now], dates kept.
  Note rotateId(DateTime now) {
    return Note(
      id: now.microsecondsSinceEpoch,
      body: body,
      dateCreated: dateCreated,
      dateModified: dateModified,
    );
  }

  /// This note with [body], marked modified at [now].
  Note edited(String body, DateTime now) => copyWith(
        body: body,
        dateModified: now.microsecondsSinceEpoch,
      );

  Note copyWith({
    int? id,
    String? body,
    int? dateCreated,
    int? dateModified,
  }) {
    return Note(
      id: id ?? this.id,
      body: body ?? this.body,
      dateCreated: dateCreated ?? this.dateCreated,
      dateModified: dateModified ?? this.dateModified,
    );
  }

  @override
  List<Object?> get props => [
        id,
        body,
        dateCreated,
        dateModified,
      ];
}
