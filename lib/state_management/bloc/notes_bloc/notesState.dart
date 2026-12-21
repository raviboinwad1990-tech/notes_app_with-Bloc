abstract class NotesState {}

class NotesInitState extends NotesState {}

class NotesLoadingState extends NotesState {}

class NotesLoadedState extends NotesState {
  final List<Map<String, dynamic>> notes;

  NotesLoadedState({required this.notes});
}

class NotesSuccessState extends NotesState {
  final String message;

  NotesSuccessState({required this.message});
}

class NotesFailureState extends NotesState {
  final String errorMessage;

  NotesFailureState({required this.errorMessage});
}