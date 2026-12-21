import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notes_with_block/screens/auth/login_page.dart';
import 'package:notes_with_block/screens/home_screen/add_notes.dart';
import 'package:notes_with_block/screens/home_screen/display_notes.dart';
import 'package:notes_with_block/screens/home_screen/update_notes.dart';
import 'package:notes_with_block/state_management/bloc/notes_bloc/notesBloc.dart';
import 'package:notes_with_block/state_management/bloc/notes_bloc/notesEvent.dart';
import 'package:notes_with_block/state_management/bloc/notes_bloc/notesState.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    context.read<NotesBloc>().add(GetNotesEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Notes'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () async {
              await (await SharedPreferences.getInstance()).setBool(
                'isLogin',
                false,
              );
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => LoginPage()),
                (route) => false,
              );
            },
            icon: Icon(Icons.logout, color: Colors.red),
          ),
        ],
      ),
      body: BlocBuilder<NotesBloc, NotesState>(
        builder: (context, state) {
          if (state is NotesLoadingState) {
            return Center(child: CircularProgressIndicator());
          }
          if (state is NotesLoadedState) {
            var myNotes = state.notes;
            return myNotes.isNotEmpty
                ? ListView.builder(
                    itemCount: myNotes.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Container(
                          margin: EdgeInsets.only(bottom: 8),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            border: Border(
                              left: BorderSide(
                                color: Colors.deepOrange,
                                width: 8,
                              ),
                            ),
                          ),
                          child: ListTile(
                            tileColor: Colors.grey.shade50,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadiusGeometry.horizontal(
                                left: Radius.circular(8),
                                right: Radius.circular(16),
                              ),
                              side: BorderSide(color: Colors.grey.shade400),
                            ),
                            leading: CircleAvatar(
                              backgroundColor: Colors.green,
                              child: Text(
                                '${index + 1}',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                            title: Text(
                              myNotes[index]['title'],
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            subtitle: Text(
                              myNotes[index]['description'],
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => UpdateNotes(
                                          index: myNotes[index]['id'],
                                        ),
                                      ),
                                    );
                                  },
                                  icon: Icon(Icons.edit, color: Colors.blue),
                                ),
                                IconButton(
                                  onPressed: () {
                                    context.read<NotesBloc>().add(
                                      DeleteNotesEvent(
                                        id: myNotes[index]['id'],
                                      ),
                                    );
                                  },
                                  icon: Icon(
                                    Icons.delete,
                                    color: Colors.red.shade700,
                                  ),
                                ),
                              ],
                            ),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                     DisplayNotes(index: index)
                                ),
                              );
                            },
                          ),
                        ),
                      );
                    },
                  )
                : Center(
                    child: const Text(
                      'No notes available',
                      style: TextStyle(fontSize: 24),
                    ),
                  );
          }
          if (state is NotesFailureState) {
            return Center(
              child: Text(state.errorMessage, style: TextStyle(fontSize: 50)),
            );
          }
          return Container();
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) {
                return AddNotes();
              },
            ),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
