import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class fetchData extends StatelessWidget {
  const fetchData({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: FirebaseFirestore.instance.collection('User').snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: Text('Loading'));
        }
        final data = snapshot.data!.docs;
        return Center(          child: Column(
            children: [
              const Text(
                'Users :',
                style: TextStyle(
                  color: Colors.blueAccent,
                  decoration: TextDecoration.underline,
                  fontWeight: FontWeight.bold,
                  decorationColor: Colors.blue,
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
                  children: data.map((doc) {
                    return SizedBox(
                      height: 90,
                      width: double.infinity,
                      child: Card(
                        margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 2),
                        child: Center(
                          child: ListTile(
                            title: const Text(
                              'Fetched User',
                              style: TextStyle(
                                color: Colors.blueAccent,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            subtitle: Padding(
                              padding: const EdgeInsets.only(top: 4.0),
                              child: Text(
                                '${doc['email']}',
                                style: const TextStyle(
                                  color: Colors.black87,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
