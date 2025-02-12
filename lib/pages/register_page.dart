import 'package:flutter/material.dart';
import 'package:food_delivery_app/components/my_button.dart';
import 'package:food_delivery_app/components/my_textfield.dart';
import 'package:food_delivery_app/services/auth/auth_service.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key, required this.onTap});

  final Function() onTap;

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  void register() async {
    final _authService = AuthService();

    if (passwordController.text == confirmPasswordController.text) {
      try {
        await _authService.signUpWithEmailPassword(
            emailController.text, passwordController.text);
      } catch (e) {
        showDialog(
            context: context,
            builder: (context) => AlertDialog(
                  title: Text(e.toString()),
                ));
      }
    } else {
      showDialog(
          context: context,
          builder: (context) => const AlertDialog(
                title: Text('Пароли не совпадают'),
              ));
    }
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
              confirmPasswordController: confirmPasswordController,
            ),
            const SizedBox(height: 15),
           _SingUpWidget(
              register: register,
            ),
            const SizedBox(height: 5),
            _LoginWidget(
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
          'Lets create an account for you',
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
      {required this.emailController,
      required this.passwordController,
      required this.confirmPasswordController});

  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;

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
          const SizedBox(height: 10),
          MyTextField(
              controller: confirmPasswordController,
              hintText: 'Confirm password',
              obscureText: true),
        ],
      ),
    );
  }
}

class _SingUpWidget extends StatelessWidget {
  final Function() register;

  const _SingUpWidget({super.key, required this.register});
  

  @override
  Widget build(BuildContext context) {
    return MyButton(
      text: 'Sing Up',
      onTap: register,
    );
  }
}

class _LoginWidget extends StatelessWidget {
  const _LoginWidget({required this.onTap});

  final Function() onTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text('Already have an account'),
        const SizedBox(width: 4),
        GestureDetector(
          onTap: onTap,
          child: Text(
            'Login Now',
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
