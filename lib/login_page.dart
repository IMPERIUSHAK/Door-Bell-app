import 'package:flutter/material.dart';
import 'package:firebase_manager/firebase_manager.dart';
import 'dart:developer' as developer;
class LoginPage extends StatefulWidget{
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}
class _LoginPageState extends State<LoginPage>{
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  void SignIn(){

    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    developer.log('$email: $password');
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Card.outlined(
            elevation: 3,
            color: Colors.white,
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children:[
                  TextField(
                    //obscureText: true,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      prefixIcon: Icon(Icons.email_rounded, color: Colors.green,),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Colors.green, width: 2),
                      ),
                      labelText: 'Email',
                      labelStyle: TextStyle(color: Colors.grey),
                    ),
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                  ),

                  const SizedBox(height: 20,),

                  TextField(
                    obscureText: true,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      prefixIcon: Icon(Icons.lock_rounded, color: Colors.green,),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Colors.green, width: 2),
                      ),
                      labelText: 'Password',
                      labelStyle: TextStyle(color: Colors.grey),
                    ),
                    controller: passwordController,
                    keyboardType: TextInputType.text,
                  ),

                  const SizedBox(height: 25,),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white
                      ),
                      onPressed: () { developer.log('Create new account');},
                      child: Text(
                        'Create new account',
                        style: TextStyle(color: Colors.green),
                      ),
                    ),
                  ),

                  const SizedBox(height: 5,),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        //side: BorderSide(color: Color(0xFF1A1A2E))
                      ),
                      onPressed: () { developer.log('Sign in method');},
                      child: Text(
                        'Sign-in',
                        style: TextStyle(color: Colors.white),
                      )
                    ),
                  )
                ],
              ),
            ),
          ),
        )
      )
    );
  }
}