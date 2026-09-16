// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables
import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
  final picker = ImagePicker();

  File? _image;
  late int _phoneNumber = 0;
  late String _name = '';
  late String _email = '';

  void loadData() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _name = prefs.getString('name') ?? '';
      _email = prefs.getString('email') ?? '';
      _phoneNumber = prefs.getInt('phoneNumber') ?? 0;
    });
  }

  Future<void> updateProfile() async {
    final prefs = await SharedPreferences.getInstance();

    final name = nameController.text.trim();
    final email = emailController.text.trim();
    final phone = phoneController.text.trim();

    String imagePath = '';
    if (_image != null) {
      imagePath = _image!.path;
    }
    await prefs.setString('name', name);
    await prefs.setString('email', email);
    await prefs.setString('phoneNumber', phone);

    if (imagePath.isNotEmpty) {
      await prefs.setString('profileImagePath', imagePath);
    } else {
      await prefs.remove('profileImagePath');
    }
    if (!mounted) return;

    context.read<myProfileProvider>().updateProfile(
          name: name,
          emaill: email,
          phoneNumberr: phone,
          imagePath: imagePath,
        );

    setState(
      () {
        _name = name;
        _email = email;
        _phoneNumber = phone;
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
            Consumer<myProfileProvider>(
              builder: (context, profileProvider, child) {
                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(
                          left: 15.0, right: 15.0, top: 20.0),
                      child: TextFormField(
                        onTapOutside: (event) =>
                            FocusScope.of(context).unfocus(),
                        style: TextStyle(fontSize: 18, color: Colors.black87),
                        initialValue: profileProvider.name,
                        decoration: InputDecoration(
                          labelText: 'Name',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.person_outline_rounded),
                        ),
                        onTapOutside: (PointerDownEvent event) {
                          FocusScope.of(context).unfocus();
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                          left: 15.0, right: 15.0, top: 20.0),
                      child: TextFormField(
                        onTapOutside: (event) =>
                            FocusScope.of(context).unfocus(),
                        groupId: FilteringTextInputFormatter.digitsOnly,
                        style: TextStyle(fontSize: 18, color: Colors.black87),
                        initialValue: _phoneNumber.toString(),
                        decoration: InputDecoration(
                          labelText: "phone Number",
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.phone_android_outlined),
                        ),
                        onTapOutside: (PointerDownEvent event) {
                          FocusScope.of(context).unfocus();
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                          left: 15.0, right: 15.0, top: 20.0),
                      child: TextFormField(
                        onTapOutside: (event) =>
                            FocusScope.of(context).unfocus(),
                        style: TextStyle(fontSize: 18, color: Colors.black87),
                        initialValue: profileProvider.email,
                        decoration: InputDecoration(
                          labelText: "email",
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.mail_outline_rounded),
                        ),
                        onTapOutside: (PointerDownEvent event) {
                          FocusScope.of(context).unfocus();
                        },
                      ),
                    ),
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
              ),
            ),
            SizedBox(
              height: 20,
            ),
            ElevatedButton(
              onPressed: resetProfile,
              child: const Text(
                'Reset Profile',
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> resetProfile() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('name');
    await prefs.remove('email');
    await prefs.remove('phoneNumber');
    await prefs.remove('profileImagePath');
    if (!mounted) return;
    context.read<myProfileProvider>().resetProfile();
    setState(() {
      _name = myProfileProvider.DefaultName;
      _email = myProfileProvider.DefaultEmail;
      _phoneNumber = myProfileProvider.DefaultPhoneNumber;
      _image = null;
      nameController.text = myProfileProvider.DefaultName;
      emailController.text = myProfileProvider.DefaultEmail;
      phoneController.text = myProfileProvider.DefaultPhoneNumber;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Profile reset to default values'),
      ),
    );
  }
}
