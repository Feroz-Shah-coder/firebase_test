import 'package:firebase_test/Constants/FontSizes.dart';
import 'package:firebase_test/extension/screen_h_w_exttension.dart';
import 'package:firebase_test/widgets/button.dart';
import 'package:flutter/material.dart';

class AuthScreen extends StatefulWidget{
  const AuthScreen({super.key});
  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  @override
  @override
  Widget build(BuildContext context) {
    final width = context.width;
    final height = context.height;
    return Scaffold(
      backgroundColor: Colors.blueGrey,
      appBar: AppBar(
        title: Center(
          child: Text('Login',
          style: TextStyle(
            color: Colors.black,
            fontSize: FontSizes.large,
          ),

          ),
        ),
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: emailController,
                    decoration: InputDecoration(
                      prefix: Icon(Icons.alternate_email),
                      hint: Text('Enter Email', style: TextStyle( color: Colors.white),),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.white, width: 2.0),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.red, width:  2.0),
                      )
                    ),
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'Enter the Email';
                      } else {
                        return null;
                      }
                    },
                  ),
                  SizedBox(height: height * 0.03,),
                  TextFormField(
                    controller: passwordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      prefix: Icon(Icons.password_sharp),
                      hint: Text('Password'),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.white, width: 2.0),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.red, width: 2.0)
                      )
                    ),
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'Enter Password';
                      } else {
                        return null;
                      }
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: height * 0.03,),
            CustomButton(
              onTap: () {
                if (_formKey.currentState!.validate()) ;
              },
              tittle: 'Login',
            ),
          ],
        ),
      ),
    );
  }
}
