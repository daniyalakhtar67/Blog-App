import 'package:blog_app/core/theme/app_pallete.dart';
import 'package:blog_app/features/auth/presentation/pages/sing_up.dart';
import 'package:blog_app/features/auth/presentation/widgets/auth_filed.dart';
import 'package:blog_app/features/auth/presentation/widgets/auth_gradient_button.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  static route () => MaterialPageRoute(builder: (context) => const LoginPage());
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formkey = GlobalKey<FormState>();
   void dispose(){
     emailController.dispose();
     passwordController.dispose();
     super.dispose();
   }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Form(
          key: formkey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Sign In.',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 50),),
              const SizedBox(height: 30),
              AuthFiled(hintText: 'Email', controller: emailController),
              const SizedBox(height: 20),
              AuthFiled(hintText: 'Password', controller: passwordController,
              isObscureText: true,
              ),
              const SizedBox(height: 20),
              const AuthGradientButton(buttonText: 'Sign In',),
              const SizedBox(height: 20),
              GestureDetector(
                onTap: (){
                  Navigator.push(context,SignUpPage.route());
                },
                child: RichText(text: TextSpan(
                  text: 'Don\'t have an account',
                  style: Theme.of(context).textTheme.titleMedium,
                  children: [
                    TextSpan(text: 'Sign In',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppPallete.gradient2,
                      fontWeight: FontWeight.bold,
                    ),
                    ),
                  ]
                )),
              )
            ],
          ),
        ),
      ),
    );
  }
}
