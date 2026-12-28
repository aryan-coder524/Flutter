import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;

const String cloudname = "m0qrnm00";
const String preset = "flutter_images";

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

  Future<void> pickimage() async {
    final file = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      maxWidth: 1600,
      imageQuality: 80,
    );
    if (file == null) return;
    final bytes = await file.readAsBytes();
    setState(() {
      image = bytes;
      filename = file.name;
      imageurl = null;
      saved = false;
    });
  }

  Future<String> uploadcloudinary() async {
    final request = http.MultipartRequest(
      'POST',
      Uri.parse('https://' + 'api.cloudinary' + '.com/v1_1/$cloudname/image/upload'),
    )
      ..fields['upload_preset'] = preset
      ..files.add(
        http.MultipartFile.fromBytes('file', image!, filename: filename),
      );

    final response = await request.send().timeout(const Duration(seconds: 60));
    final body = await response.stream.bytesToString();
    if (response.statusCode != 200) {
      throw Exception('Error occurred: $body');
    }
    return jsonDecode(body)['secure_url'] as String;
  }

  Future<void> upload() async {
    if (image == null) return;
    setState(() {
      loading = true;
    });
    try {
      imageurl ??= await uploadcloudinary();
    } catch (error) {
      print(error);
    } finally {
      setState(() {
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (image != null)
          Image.memory(
            image!,
            height: 100,
          ),
        ElevatedButton(
          onPressed: loading ? null : pickimage,
          child: const Text('Select Image'),
        ),
        const SizedBox(height: 10),
        ElevatedButton(
          onPressed: (loading || image == null) ? null : upload,
          child: const Text('Upload'),
        ),
      ],
    );
  }
}
