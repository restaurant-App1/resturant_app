// ignore_for_file: prefer_const_constructors

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:restorant/providers/myProfile_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();

  final picker = ImagePicker();

  File? _image;
  late String _phoneNumber = "+";
  late String _name = '';
  late String _email = '';

  Future<void> loadData() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final savedName = prefs.getString('name') ?? '';
    final savedEmail = prefs.getString('email') ?? '';
    final savedPhone = prefs.getString('phoneNumber') ?? '+';
    final savedImagePath = prefs.getString('profileImagePath');
    if (!mounted) return;
    setState(() {
      _name = savedName;
      _email = savedEmail;
      _phoneNumber = savedPhone;

      nameController.text = savedName;
      emailController.text = savedEmail;
      phoneController.text = savedPhone;

      if (savedImagePath != null && savedImagePath.isNotEmpty) {
        final imageFile = File(savedImagePath);
        if (imageFile.existsSync()) {
          _image = imageFile;
        }
      }
    });
  }

  Future<void> updateProfile() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    await prefs.setString('name', nameController.text);
    await prefs.setString('email', emailController.text);
    await prefs.setString('phoneNumber', phoneController.text);
    if (_image != null) {
      prefs.setString('profileImagePath', _image!.path);
    }
    if (!mounted) return;
    setState(
      () {
        _name = nameController.text;
        _email = emailController.text;
        _phoneNumber = phoneController.text;
      },
    );
  }

  @override
  void initState() {
    super.initState();
    loadData();
  }

  @override
  Widget build(BuildContext context) {
    Future selectImage() async {
      final pickedFile = await picker.pickImage(source: ImageSource.gallery);

      if (pickedFile == null) return;
      final imageFile = File(pickedFile.path);

      if (!mounted) return;

      setState(
        () {
          _image = imageFile;
        },
      );
      await updateProfile();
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
            Consumer<myProfileProvider>(
              builder: (context, profileProvider, child) {
                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(
                        left: 15.0,
                        right: 15.0,
                        top: 20.0,
                      ),
                      child: TextFormField(
                        controller: nameController,
                        decoration: InputDecoration(
                          labelText: 'Name',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.person_outline_rounded),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                          left: 15.0, right: 15.0, top: 20.0),
                      child: TextFormField(
                        controller: phoneController,
                        decoration: InputDecoration(
                          labelText: 'Phone Number',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.phone_android_outlined),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                          left: 15.0, right: 15.0, top: 20.0),
                      child: TextFormField(
                        controller: emailController,
                        decoration: InputDecoration(
                          labelText: 'Email',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.mail_outline_rounded),
                        ),
                      ),
                    )
                  ],
                );
              },
            ),
            Padding(
                padding: const EdgeInsets.only(top: 20.0),
                child: ElevatedButton(
                  onPressed: () async {
                    await updateProfile();

                    if (!mounted) return;

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Profile saved successfully'),
                      ),
                    );
                  },
                  child: const Text('Update Profile'),
                ))
          ],
        ),
      ),
    );
  }
}
