abstract class AuthState {}

class AuthInitialState extends AuthState {}

class CreateAccountLoadingState extends AuthState {}

class CreateAccountSuccessState extends AuthState {
  final String message;

  CreateAccountSuccessState({required this.message});
}

class CreateAccountFailureState extends AuthState {
  final String failureMassage;

  CreateAccountFailureState({required this.failureMassage});
}

class LoginLoadingState extends AuthState {}

class LoginSuccessState extends AuthState {
  final String message;

  LoginSuccessState({required this.message});
}

class LoginFailureState extends AuthState {
  final String failureMessage;

  LoginFailureState({required this.failureMessage});
}

class ForgotPasswordLoadingState extends AuthState {}

class ForgotPasswordSuccessState extends AuthState {
  final String message;

  ForgotPasswordSuccessState({required this.message});
}

class ForgotPasswordFailureState extends AuthState {
  final String failureMessage;

  ForgotPasswordFailureState({required this.failureMessage});
}

class ResetPasswordLoadingState extends AuthState {}

class ResetPasswordSuccessState extends AuthState {
  final String message;
  ResetPasswordSuccessState({required this.message,});
}

