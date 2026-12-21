import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes_with_block/database/database_helper.dart';

class UserNameEvent {}

class UserNameBloc extends Bloc<UserNameEvent, List<Map<String, dynamic>>> {
  UserNameBloc() : super([]) {
    on<UserNameEvent>(((event, emit) async {
      var db = await DatabaseHelper.instance.database;
      var data = await db.query('user_data');
      if(data.isNotEmpty){
        emit(data);
      }
    }));
  }
}
