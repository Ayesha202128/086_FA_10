

import 'package:demo/auth/auth_service.dart';
import 'package:flutter/material.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _emailController =TextEditingController();

  final _passwordController=TextEditingController();

  final _confirmPassController=TextEditingController();

  void signUp() async{

    final email =_emailController.text;
    final password =_passwordController.text;
    final confirmPassword =_confirmPassController.text;
    final authservice =AuthService();

    if(password!= confirmPassword){
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Passward don't match!")));
        return;
    }
    try{
      //auth service er sign up call korbo

      await authservice.signUpWithEmailPassword(email, password);
      if(mounted){
        ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Registation Successfull")));

      }

    }catch(e){
      if(mounted){ //if mounted =true 
      SnackBar(content: Text("Error : $e"));

          }


    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(flex: 2, child: Container()),

        Expanded(
          flex: 6,
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "Sign Up",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.purple,
                  ),
                ),
                const SizedBox(height: 20),
                TextField(
                  //controller: _emailController,
                  controller:_emailController,
                  decoration: const InputDecoration(
                    labelText: "Email",
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 15),
                TextField(

                  controller: _passwordController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: "Password",
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 15),
                TextField(

                  //confirm password er controller
                  controller: _confirmPassController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: "Confirm Password",
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple,
                    foregroundColor: Colors.white, 
                    minimumSize: const Size(double.infinity, 50),
                  ),
                
                  onPressed: signUp,
                  child: const Text("Sign Up"),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
