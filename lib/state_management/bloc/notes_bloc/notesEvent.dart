import 'package:flutter/cupertino.dart';

abstract class NotesEvent {}

class GetNotesEvent extends NotesEvent {}

class AddNotesEvent extends NotesEvent {
  final String title;
  final String description;
  final BuildContext context;

  AddNotesEvent({
    required this.title,
    required this.description,
    required this.context,
  });
}

class UpdateNotesEvent extends NotesEvent {
  final int id;
  final String title;
  final String description;
  final BuildContext context;

  UpdateNotesEvent({
    required this.id,
    required this.title,
    required this.description,
    required this.context,
  });
}

class DeleteNotesEvent extends NotesEvent {
  final int id;

  DeleteNotesEvent({required this.id});
}