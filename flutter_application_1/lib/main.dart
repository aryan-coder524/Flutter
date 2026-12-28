import 'package:flutter_application_1/imageuploading.dart';
import 'package:flutter_application_1/login.dart';
import 'package:material_ui/material_ui.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_application_1/firebase_service.dart';
import 'package:flutter_application_1/firebasefetch.dart';
import 'package:flutter_application_1/signup.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform
  ); 
  debugPrint('Firebase Connected: ${Firebase.app().name}');
  debugPrint('Project ID: ${Firebase.app().options.projectId}');
  runApp(const MainApp());  
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
       body: Imageuploading(), 
      )
    );
  }
}
// --After Copying--
// flutter updrate
// flutter pub get 
  
// --Steps to initialize Firebase--

// 1. npm install -g firebase-tools
// 2. firebase login
// 3. dart pub global activate flutterfire_cli
// 4. flutter pub add firebase_core cloud_firestore
// 5. flutterfire configure 

// --Git Push--

// 1. git add .
// 2. git commit -m " "
// 3. git push
