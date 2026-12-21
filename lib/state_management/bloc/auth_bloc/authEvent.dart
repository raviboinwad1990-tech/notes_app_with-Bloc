import 'package:flutter/widgets.dart';
import 'package:notes_with_block/modals/user_model.dart';

abstract class AuthEvent {}

class CreateAccountEvent extends AuthEvent {
  UserModel userModel;

  CreateAccountEvent({required this.userModel});
}

class LoginEvent extends AuthEvent {
  // ignore: non_constant_identifier_names
  String loginId, password;
  BuildContext context;


  LoginEvent({required this.loginId, required this.password, required this.context});
}

class ForgotPasswordEvent extends AuthEvent {
  String loginId;
  BuildContext context;

  ForgotPasswordEvent({required this.loginId, required this.context});
}

class ResetPasswordEvent extends AuthEvent {
  String password;
  BuildContext context;
  ResetPasswordEvent({required this.password, required this.context});
}
