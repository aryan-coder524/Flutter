import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:material_ui/material_ui.dart';

class fetchData extends StatelessWidget {
  const fetchData({super.key});

  @override
   Widget build(BuildContext context) {
   
 return Material(
 child:  StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance.collection('User').snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return const Center(child: Text("Error fetching data",style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold,),));
        }
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        final data = snapshot.data!.docs;

        return ListView.builder(
          padding: const EdgeInsets.all(5.0),
          itemCount: data.length,
          itemBuilder: (context, index) {
            final newdata = data[index];
            final name = newdata['name'];
            return ListTile(
              title: Text(name, style: 
              TextStyle(
                color: Color(0xFF494851),
                fontSize: 20,
                decoration: TextDecoration.underline,
                decorationColor: Color.fromARGB(255, 29, 29, 29),
                fontWeight: FontWeight.bold,
                decorationThickness: 2.3,
              )
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit),
                    onPressed: () {
                      // Handle edit action
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () {
                      // Handle delete action
                    },
                  ),
                ],
              ),
            );
          },
        );
      },
    )
 );
  }
}