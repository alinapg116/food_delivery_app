import 'package:flutter/material.dart';
import 'package:food_delivery_app/components/my_button.dart';
import 'package:food_delivery_app/components/my_textfield.dart';
import 'package:food_delivery_app/services/auth/auth_service.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key, required this.onTap});

  final Function() onTap;

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  void login() async {
     final _authService = AuthService();
     try{
      await _authService.signInWithEmailPassword(emailController.text, passwordController.text);
     } catch (e) {
      showDialog(
          context: context,
          builder: (context) => AlertDialog(
                title: Text(e.toString()),
              ));
     }
  }

  void forgotPassword() {
    showDialog(
        context: context,
        builder: (context) => const AlertDialog(
              title: Text('Забыли пароль'),
            ));
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const _LogoWidget(),
            const SizedBox(height: 25),
            _EmailAndPasswordWidget(
              emailController: emailController,
              passwordController: passwordController,
            ),
            const SizedBox(height: 15),
            _SingInWidget(
              onTap: login,
            ),
            const SizedBox(height: 5),
            _RegisterWidget(
              onTap: widget.onTap,
            )
          ],
        ),
      ),
    );
  }
}

class _LogoWidget extends StatelessWidget {
  const _LogoWidget();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(
          Icons.lock_open_rounded,
          size: 100,
          color: Theme.of(context).colorScheme.inversePrimary,
        ),
        Text(
          'Food Delivery App',
          style: TextStyle(
              fontSize: 16,
              color: Theme.of(context).colorScheme.inversePrimary),
        )
      ],
    );
  }
}

class _EmailAndPasswordWidget extends StatelessWidget {
  const _EmailAndPasswordWidget(
      {required this.emailController, required this.passwordController});

  final TextEditingController emailController;
  final TextEditingController passwordController;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child: Column(
        children: [
          MyTextField(
              controller: emailController,
              hintText: 'Email',
              obscureText: false),
          const SizedBox(height: 10),
          MyTextField(
              controller: passwordController,
              hintText: 'Password',
              obscureText: true),
        ],
      ),
    );
  }
}

class _SingInWidget extends StatelessWidget {
  const _SingInWidget({required this.onTap});

  final Function() onTap;

  @override
  Widget build(BuildContext context) {
    return MyButton(
      text: 'Sing In',
      onTap: onTap,
    );
  }
}

class _RegisterWidget extends StatelessWidget {
  const _RegisterWidget({required this.onTap});

  final Function() onTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text('Not a member?'),
        const SizedBox(width: 4),
        GestureDetector(
          onTap: onTap,
          child: Text(
            'Register Now',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.inversePrimary,
            ),
          ),
        )
      ],
    );
  }
}
