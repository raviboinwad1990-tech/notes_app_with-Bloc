import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notes_with_block/screens/auth/login_page.dart';
import 'package:notes_with_block/screens/home_screen/home_page.dart';
import 'package:notes_with_block/state_management/bloc/user_name_bloc/username_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool isLogin = false;

  @override
  void initState() {
    super.initState();
    context.read<UserNameBloc>().add(UserNameEvent());
    checkLogin();
  }

  void checkLogin() async {
    await Future.delayed(const Duration(seconds: 4));
    isLogin =
        (await SharedPreferences.getInstance()).getBool('isLogin') ?? false;
    if (isLogin) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => HomePage()),
        ((route) => false),
      );
    } else {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => LoginPage()),
        ((route) => false),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.receipt_long, size: 34, color: Colors.green),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Welcome To ',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Colors.deepOrange,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            BlocBuilder<UserNameBloc, List<Map<String, dynamic>>>(
              builder: (context, state) {
                var userName = state;
                return state.isNotEmpty
                    ? Text(userName[0]['name'])
                    : Text('dimag kharab');
              },
            ),
            const SizedBox(height: 34),
            const SizedBox(
              height: 30,
              width: 30,
              child: CircularProgressIndicator(
                strokeWidth: 3,
                color: Colors.deepOrange,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
