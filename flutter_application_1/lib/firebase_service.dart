import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
      

class storeData extends StatelessWidget {
  const storeData({super.key});

  Future<void> sendData() async{
    final user =  FirebaseFirestore.instance;
    await user.collection('User').add({
      'name': 'Ali',
      'email': 'ali@gmail.com'
    });
  }

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(onPressed: sendData, child: Text('Submit Data'));
  }
}
