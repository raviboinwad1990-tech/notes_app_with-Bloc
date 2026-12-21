import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notes_with_block/database/database_helper.dart';
import 'package:notes_with_block/screens/auth/login_page.dart';
import 'package:notes_with_block/screens/auth/reset_password.dart';
import 'package:notes_with_block/screens/home_screen/home_page.dart';
import 'package:notes_with_block/state_management/bloc/auth_bloc/authEvent.dart';
import 'package:notes_with_block/state_management/bloc/auth_bloc/authState.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthInitialState()) {
    on<CreateAccountEvent>((event, emit) async {
      emit(CreateAccountLoadingState());

      var db = await DatabaseHelper.instance.database;

      List<Map<String, dynamic>> userExist = await db.query('user_data');

      if (userExist.isEmpty) {
        int insert = await db.insert('user_data', event.userModel.toMap());
        if (insert > 0) {
          emit(
            CreateAccountSuccessState(message: 'Account created successfully'),
          );
        }
      }
      else {
        emit(
          CreateAccountFailureState(
            failureMassage: 'Already have an account',
          ),
        );
      }
    });

    on<LoginEvent>((event, emit) async {
      emit(LoginLoadingState());

      var db = await DatabaseHelper.instance.database;
      List<Map<String, dynamic>> userExist = await db.query('user_data');

      if (userExist.isEmpty) {
        emit(LoginFailureState(failureMessage: 'Create Account First'));
      }
      if (userExist[0]['mobile'] == event.loginId &&
          userExist[0]['password'] == event.password) {
        emit(LoginSuccessState(message: 'WELCOME ${userExist[0]['name']}'));
        Navigator.pushAndRemoveUntil(
          event.context,
          MaterialPageRoute(
            builder: (context) => HomePage(),
          ),
              (route) => false,
        );
      }
      else {
        emit(LoginFailureState(failureMessage: 'Incorrect userid or password'));
      }
    });

    on<ForgotPasswordEvent>((event, emit) async {
      emit(ForgotPasswordLoadingState());

      var db = await DatabaseHelper.instance.database;
      List<Map<String, dynamic>> userExist = await db.query('user_data');

      if (userExist.isEmpty) {
        emit(ForgotPasswordFailureState(failureMessage: 'You have no Account'));
      }
      if (userExist[0]['mobile'] != event.loginId) {
        emit(ForgotPasswordFailureState(failureMessage: 'Invalid User ID'));
      }

      if (userExist[0]['mobile'] == event.loginId){
        // ignore: use_build_context_synchronously
        Navigator.push(
          event.context,
          MaterialPageRoute(builder: (context) => const ResetPassword()),
        );
      }
    });
    on<ResetPasswordEvent>((event, emit) async {
      emit(ResetPasswordLoadingState());
      var db = await DatabaseHelper.instance.database;

      int update = await db.update(
        'user_data',
        {'password': event.password},
        where: 'id = ?',
        whereArgs: [1],
      );

      if (update > 0) {
        emit(
          ResetPasswordSuccessState(message: 'Password updated Successfully'),
        );
        Navigator.pushAndRemoveUntil(
          event.context,
          MaterialPageRoute(
            builder: (context) => LoginPage(),
          ),
              (route) => false,
        );
      }
    });
  }
}
