// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final picker = ImagePicker();
  File? _image;

  @override
  Widget build(BuildContext context) {
    Future selectImage() async {
      final pickedFile = await picker.pickImage(source: ImageSource.gallery);

      if (!mounted) return;

      setState(
        () {
          if (pickedFile != null) {
            _image = File(pickedFile.path);
          }
        },
      );
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text("My Profile"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(
              child: Divider(
                color: Colors.grey,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 10.0),
              child: Material(
                elevation: 10,
                shape: CircleBorder(),
                child: GestureDetector(
                  // borderRadius: BorderRadius.all(Radius.circular(70)),
                  onTap: selectImage,
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                    ),
                    child: _image != null
                        ? CircleAvatar(
                            radius: 70,
                            child: ClipOval(
                              child: Image.file(
                                fit: BoxFit.cover,
                                _image!,
                                height: 150,
                                width: 150,
                              ),
                            ),
                          )
                        : CircleAvatar(
                            radius: 70,
                            backgroundImage: NetworkImage(
                                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSSNyA3c91V_dPVwyNRzNmBWc7HorGaVhUS9VEpv7NiuwshlflIQg&s&ec=121966422'),
                          ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

pickImage(ImageSource source) async {
  var imagepicker = ImagePicker();
  XFile? _file = await imagepicker.pickImage(source: source);
  if (_file != null) {
    return await _file.readAsBytes();
  }
}
