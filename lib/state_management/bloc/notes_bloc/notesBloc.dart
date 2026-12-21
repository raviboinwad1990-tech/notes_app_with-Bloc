import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes_with_block/database/database_helper.dart';
import 'package:notes_with_block/state_management/bloc/notes_bloc/notesEvent.dart';
import 'package:notes_with_block/state_management/bloc/notes_bloc/notesState.dart';

class NotesBloc extends Bloc<NotesEvent, NotesState> {
  NotesBloc() : super(NotesInitState()) {
    on<GetNotesEvent>(((event, emit) async {
      emit(NotesLoadingState());
      var db = await DatabaseHelper.instance.database;
      emit(NotesLoadedState(notes: await db.query('notes')));
    }));
    on<AddNotesEvent>(((event, emit) async {
      emit(NotesLoadingState());
      int added = (await (await DatabaseHelper.instance.database).insert(
        'notes',
        {
          'title': event.title,
          'description': event.description,
          'created_on': DateTime.now().millisecondsSinceEpoch.toString(),
        },
      ));
      if (added > 0) {
        add(GetNotesEvent());
        Navigator.pop(event.context);
      } else {
        emit(NotesFailureState(errorMessage: 'Something went wrong'));
      }
    }));
    on<UpdateNotesEvent>(((event, emit) async {
      emit(NotesLoadingState());
      int added = (await (await DatabaseHelper.instance.database).update(
        'notes',
        {
          'title': event.title,
          'description': event.description,
          'created_on': DateTime.now().millisecondsSinceEpoch.toString(),
        },
        where: 'id = ?',
        whereArgs: [event.id],
      ));
      if (added > 0) {
        add(GetNotesEvent());
        Navigator.pop(event.context);
      } else {
        emit(NotesFailureState(errorMessage: 'Something went wrong'));
      }
    }));
    on<DeleteNotesEvent>(((event, emit) async {
      emit(NotesLoadingState());
      var delete = (await (await DatabaseHelper.instance.database).delete(
        'notes',
        where: 'id = ?',
        whereArgs: [event.id]
      ));
      if (delete > 0) {
        add(GetNotesEvent());
      }
    }));
  }
}
