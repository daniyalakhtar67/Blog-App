import 'package:blog_app/core/theme/app_pallete.dart';
import 'package:flutter/material.dart';

class AuthFiled extends StatelessWidget {
  final String hintText;
  final TextEditingController controller;
  final bool isObscureText;
  const AuthFiled({super.key,
    required this.hintText,
    required this.controller,
    this.isObscureText = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.all(27),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: AppPallete.borderColor,
            width: 3,
          ),
          borderRadius: BorderRadius.circular(10),
        ),
       focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: AppPallete.gradient2,
            width: 3,
          ),
         borderRadius: BorderRadius.circular(10),
       ),
       hintText: hintText,
      ),
      validator: (value){
        if(value!.isEmpty){
          return"$hintText is missing!";
        }
        return null;
      },
      obscureText: isObscureText,
      obscuringCharacter: '*',
    );
  }
}
