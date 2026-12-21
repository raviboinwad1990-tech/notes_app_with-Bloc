import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notes_with_block/state_management/bloc/notes_bloc/notesBloc.dart';
import 'package:notes_with_block/state_management/bloc/notes_bloc/notesState.dart';

class DisplayNotes extends StatelessWidget {
  int index;

  new({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back),
        ),
      ),
      body: BlocBuilder<NotesBloc, NotesState>(
        builder: (context, state) {
          if (state is NotesLoadedState){
            var notes = state.notes;
            return notes.isNotEmpty ? Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    ' Title:',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  Text(notes[index]['title']),
                  SizedBox(height: 50),
                  Text(
                    ' description:',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  Text(notes[index]['description']),
                ],
              ),
            ) : Text('');
          }
         return Text('');
        },
      ),
    );
  }
}
