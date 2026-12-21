import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'package:notes_with_block/screens/home_screen/splash_screen.dart';
import 'package:notes_with_block/state_management/bloc/auth_bloc/authBloc.dart';
import 'package:notes_with_block/state_management/bloc/notes_bloc/notesBloc.dart';
import 'package:notes_with_block/state_management/bloc/user_name_bloc/username_bloc.dart';

void main() {
  runApp(MultiBlocProvider(
    providers: [
      BlocProvider<AuthBloc>(
        create: (context) => AuthBloc(),
      ),
      BlocProvider<NotesBloc>(
        create: (context) => NotesBloc(),
      ),
      BlocProvider<UserNameBloc>(
        create: (_) => UserNameBloc(),
      ),
    ],
    child: const MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.white),
      ),
      home: BlocProvider(
        create: (context) => AuthBloc(),
        child: const SplashScreen(),
      )
    );
  }
}

