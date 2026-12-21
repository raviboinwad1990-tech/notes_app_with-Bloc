import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notes_with_block/state_management/bloc/auth_bloc/authBloc.dart';
import 'package:notes_with_block/state_management/bloc/auth_bloc/authEvent.dart';
import 'package:notes_with_block/state_management/bloc/auth_bloc/authState.dart';

class ResetPassword extends StatefulWidget {
  const ResetPassword({super.key});

  @override
  State<ResetPassword> createState() => _ResetPasswordState();
}

class _ResetPasswordState extends State<ResetPassword> {
  final resetPasswordFormKey = GlobalKey<FormState>();
  final TextEditingController password = TextEditingController();
  final TextEditingController confirmPassword = TextEditingController();

  bool _newPasswordVisible = false;
  bool _reEnterNewPasswordVisible = false;
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            StatefulBuilder(
              builder: (context, setState) {
                return Form(
                  key: resetPasswordFormKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('  Create New Password: '),
                      const SizedBox(height: 2),
                      TextFormField(
                        controller: password,
                        obscureText: !_newPasswordVisible,
                        textInputAction: TextInputAction.next,
                        inputFormatters: [LengthLimitingTextInputFormatter(30)],
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.lock),
                          prefixIconColor: Colors.deepOrange,
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(
                              color: Colors.grey,
                              width: 1.2,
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
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                _newPasswordVisible = !_newPasswordVisible;
                                _reEnterNewPasswordVisible = false;
                              });
                            },
                            icon: Icon(
                              _newPasswordVisible
                                  ? Icons.visibility_rounded
                                  : Icons.visibility_off_rounded,
                            ),
                          ),
                          suffixIconColor: Colors.deepOrange,
                        ),
                        validator: (value) {
                          if (value == null ||
                              value.isEmpty ||
                              value.length <= 4) {
                            return 'Enter password above 4 letters';
                          } else {
                            return null;
                          }
                        },
                      ),
                      const SizedBox(height: 12),
                      const Text('  Re-Enter New Password: '),
                      const SizedBox(height: 2),
                      TextFormField(
                        controller: confirmPassword,
                        obscureText: !_reEnterNewPasswordVisible,
                        inputFormatters: [LengthLimitingTextInputFormatter(30)],
                        textInputAction: TextInputAction.done,
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.lock),
                          prefixIconColor: Colors.deepOrange,
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(
                              color: Colors.grey,
                              width: 1.2,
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
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                _reEnterNewPasswordVisible =
                                    !_reEnterNewPasswordVisible;
                                _newPasswordVisible = false;
                              });
                            },
                            icon: Icon(
                              _reEnterNewPasswordVisible
                                  ? Icons.visibility_rounded
                                  : Icons.visibility_off_rounded,
                            ),
                          ),
                          suffixIconColor: Colors.deepOrange,
                        ),
                        validator: (value) {
                          if (value == null ||
                              value.isEmpty ||
                              value.length < 4 ||
                              password.text != confirmPassword.text) {
                            return 'Enter password above 4 letters and up down same';
                          } else {
                            return null;
                          }
                        },
                      ),
                      const SizedBox(height: 60),
                      BlocConsumer<AuthBloc, AuthState>(
                        builder: (context, state) {
                          return SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.deepOrange,
                                foregroundColor: Colors.white,
                              ),
                              onPressed: isLoading
                                  ? null
                                  : () async {
                                      if (resetPasswordFormKey.currentState!
                                          .validate()) {
                                        context.read<AuthBloc>().add(
                                          ResetPasswordEvent(
                                            password: password.text,
                                            context: context,
                                          ),
                                        );
                                      }
                                    },
                              child: const Text('Reset Password'),
                            ),
                          );
                        },
                        listener: (context, state) {

                          if (state is ResetPasswordLoadingState) {
                            isLoading = true;
                          }

                          if (state is ResetPasswordSuccessState) {
                            isLoading = false;
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(state.message),
                                backgroundColor: Colors.green,
                              ),
                            );
                          }
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
