import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () async {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
            var myCollection = await _firestore.collection('teacher').get();
            print("my collection ${myCollection.docs[0].data()}"); 
          },
          icon: Icon(Icons.install_desktop),
        )
      ),
      body: Text("Profile Screen", style: TextStyle(fontSize: 30, fontWeight: FontWeight.w900,),),
    );
  }
}