import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  XFile? userImage;
  String name = "";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFFFFB6D5),
        foregroundColor: Colors.black87,
        elevation: 0,
        title: Text("Profile", style: TextStyle(fontSize: 18)),
      ),
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFD6E8), Color(0xFFD6F6FF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: GestureDetector(
                child: Stack(
                  children: [
                    CircleAvatar(
                      backgroundColor: Colors.white,
                      radius: 70,
                      backgroundImage: userImage != null
                          ? FileImage(File(userImage!.path))
                          : const AssetImage("assets/images/back.png")
                                as ImageProvider,
                    ),
                  ],
                ),
                onTap: () => image(),
              ),
            ),
            Text(""),
          ],
        ),
      ),
    );
  }
  void image() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.camera);
    userImage = image;
    setState(() {});
  }
}
