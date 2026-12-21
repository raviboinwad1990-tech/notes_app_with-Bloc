import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notes_with_block/state_management/bloc/auth_bloc/authBloc.dart';
import 'package:notes_with_block/state_management/bloc/auth_bloc/authEvent.dart';
import 'package:notes_with_block/state_management/bloc/auth_bloc/authState.dart';

class ForgotPassword extends StatefulWidget {
  const new({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  final forgotPasswordFormKey = GlobalKey<FormState>();

  final TextEditingController loginId = TextEditingController();
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // resizeToAvoidBottomInset: false,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('  Registered Mobile No:'),
            const SizedBox(height: 2),
            Form(
              key: forgotPasswordFormKey,
              child: TextFormField(
                controller: loginId,
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  LengthLimitingTextInputFormatter(10),
                  FilteringTextInputFormatter.digitsOnly,
                ],
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.mobile_friendly),
                  prefixIconColor: Colors.blue,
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
                    borderSide: const BorderSide(color: Colors.red, width: 1.2),
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Colors.red, width: 2.2),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.length != 10) {
                    return 'Enter valid Registered No';
                  } else {
                    return null;
                  }
                },
              ),
            ),
            const SizedBox(height: 15),
            BlocConsumer<AuthBloc, AuthState>(
              builder: (context, state) {
                return SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: isLoading
                        ? null
                        : () async {
                            if (forgotPasswordFormKey.currentState!
                                .validate()) {
                              context.read<AuthBloc>().add(
                                ForgotPasswordEvent(
                                  loginId: loginId.text,
                                  context: context,
                                ),
                              );
                            }
                          },
                    child: const Text('Next'),
                  ),
                );
              },
              listener: (context, state) {
                if (state is ForgotPasswordLoadingState) {
                  isLoading = true;
                }
                if (state is ForgotPasswordSuccessState) {
                  isLoading = false;
                }

                if (state is ForgotPasswordFailureState) {
                  isLoading = false;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(state.failureMessage),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
