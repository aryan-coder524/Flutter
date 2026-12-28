import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:material_ui/material_ui.dart';

class fetchData extends StatelessWidget {
  const fetchData({super.key});

  Future<void> deleteUser(String docID) async{
    await FirebaseFirestore.instance.collection('User').doc(docID).delete();
  }

  Future<void> updateUser(String docID, String myname) async{
    await FirebaseFirestore.instance.collection('User').doc(docID).update({'name': myname});
  }

void updateAll(BuildContext context, String docID, String name) {
  final controller = TextEditingController(text: name);
  showDialog(
  context: context,
  builder: (ctx) => AlertDialog(
    title: const Text('Edit Name'),
    content: TextField(
      controller: controller,
      decoration: const InputDecoration(
        labelText: 'Name'
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(ctx),
         child: const Text('Cancel')
         ),
         ElevatedButton(
          onPressed: () async{
            await updateUser(docID, controller.text.trim());
          },
           child: Text('Save')
           )
    ],
  ));
 }

void confirmDelete(BuildContext context,String docID) {
    print("Delete method is run!");
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete'),
        content: const Text('Are you sure that you want to delete this item?'),
        actions: [
          ElevatedButton(onPressed: () async{
            await deleteUser(docID);
          },
          child: Text('Yes'),
          ),
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text('No')),
        ],
      )
      );
  }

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
                fontWeight: FontWeight.bold,
              )
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit),
                    onPressed: () => updateAll(context, newdata.id, name),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () => confirmDelete(context, newdata.id),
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