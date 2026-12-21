import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notes_with_block/state_management/bloc/notes_bloc/notesBloc.dart';
import 'package:notes_with_block/state_management/bloc/notes_bloc/notesEvent.dart';

class UpdateNotes extends StatefulWidget {
  final int index;

  const UpdateNotes({super.key, required this.index});

  @override
  State<UpdateNotes> createState() => _UpdateNotesState();
}

class _UpdateNotesState extends State<UpdateNotes> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController title = TextEditingController();
  final TextEditingController description = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Update notes'),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 120),
                Text('  Title'),
                const SizedBox(height: 2),
                Column(
                  children: [
                    TextFormField(
                      controller: title,
                      textInputAction: TextInputAction.next,
                      decoration: InputDecoration(
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: Colors.grey,
                            width: 1.5,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: Colors.green,
                            width: 2.2,
                          ),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: Colors.red,
                            width: 1.2,
                          ),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: Colors.red,
                            width: 2.2,
                          ),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.length <= 4) {
                          return 'title must be 4 letters above';
                        } else {
                          return null;
                        }
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text('  Description'),
                const SizedBox(height: 2),
                TextFormField(
                  controller: description,
                  textInputAction: TextInputAction.done,
                  minLines: 4,
                  maxLines: 4,
                  decoration: InputDecoration(
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Colors.grey,
                        width: 1.5,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Colors.green,
                        width: 2.2,
                      ),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Colors.red,
                        width: 1.2,
                      ),
                    ),
                    focusedErrorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Colors.red,
                        width: 2.2,
                      ),
                    ),
                  ),
                  validator: (value) {
                    if (value == null ||
                        value.length <= 10 ||
                        value.length >= 100) {
                      return 'Description must be 10-100 letters only';
                    } else {
                      return null;
                    }
                  },
                ),
                const SizedBox(height: 50),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        context.read<NotesBloc>().add(
                          UpdateNotesEvent(
                            id: widget.index,
                            title: title.text,
                            description: description.text, context: context,
                          ),
                        );
                      }
                    },
                    child: Text('Update Notes'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
