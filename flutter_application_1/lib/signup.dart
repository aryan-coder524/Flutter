import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

  


class _SignupState extends State<Signup> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  void signup() async{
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Icon(
                  Icons.person,
                  size: 50,
                  color: Colors.blue,
                ),
                Text(
                  'Create Account',
                  style: TextStyle(fontSize: 20),
                ),
                // SizedBox(height: 10,),
                // TextField(
                //   textInputAction: TextInputAction.next,
                //   decoration: InputDecoration(
                //     prefixIcon: Icon(Icons.person),
                //     labelText: 'Enter Name',
                //     border: OutlineInputBorder()
                //   ),
                // ),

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
                ElevatedButton(onPressed: (){
                  signup();
                },
                child: Text('Sign Up'),)
              ],
            ),
          ),
        )
        ),
    );
  }
}