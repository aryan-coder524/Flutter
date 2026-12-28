import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_application_1/forgetpassword.dart';
import 'package:material_ui/material_ui.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  void login() async{
    final email = emailController.text.trim();
    final password = passwordController.text.trim();
    try{
      final credit = await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: password
        );
        await FirebaseFirestore.instance.collection('addUser').doc(credit.user!.uid).set({
          'email':email
        });
    }
    catch(error){
      print(error);
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(24),
            child: Container(
              constraints: BoxConstraints(maxWidth: 400),
              padding: EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.grey.shade300, width: 1),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 15,
                    offset: Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Icon(
                  Icons.person,
                  size: 50,
                  color: Colors.blue,
                ),
                Text(
                  'Login',
                  style: TextStyle(fontSize: 20),
                ),

                SizedBox(height: 10,),
                TextField(
                  controller: emailController,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.email),
                    labelText: 'Enter Email',
                    border: OutlineInputBorder()
                  ),
                ),

                SizedBox(height: 10,),
                TextField(
                  controller: passwordController,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.lock),
                    labelText: 'Enter Password',
                    border: OutlineInputBorder()
                  ),
                ),
                SizedBox(height: 10,),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: (){
                      Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const forgetPassword()));
                    },
                     child: Text('Forgot Password', style: TextStyle(
                      fontFamily: 'Times New Roman',
                      color: const Color(0xFF000080),
                      fontSize: 14,
                      decoration: TextDecoration.underline,
                      decorationColor: Color(0xFF000080),
                      decorationThickness: 1.5
                     ),)
                     ),
                ),
                ElevatedButton(onPressed: (){
                  login();
                },
                child: Text('Login'),)
              ],
            ),
            ),
          ),
        )
        ),
    );
  }
}

