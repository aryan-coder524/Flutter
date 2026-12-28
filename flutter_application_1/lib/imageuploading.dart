import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart';

const String cloudname="m0qrnm00";
const String preset="flutter_images";

class Imageuploading extends StatefulWidget {
  const Imageuploading({super.key});

  @override
  State<Imageuploading> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<Imageuploading> {

Uint8List? image;
String? filename;
bool loading = false;
String? imageurl;
bool saved = false;

Future <void> pickimage() async{
  final file = await ImagePicker().pickImage(source: ImageSource.gallery, maxWidth: 1600, imageQuality: 80);
  if(file == null) return;
  final bytes = await file.readAsBytes();
  setState(() {
    image = bytes;
    filename = file.name;
    imageurl = null;
    saved = false;
  });
}

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if(image!=null) Image.memory(image!, height: 100,),
        ElevatedButton(
          onPressed: loading? null : pickimage,
          child: Text('Select Image')
          ),
          SizedBox(height: 10),
          ElevatedButton(
            onPressed: (){},
            child: Text('Upload')
          ),

      ],
    );
  }
}