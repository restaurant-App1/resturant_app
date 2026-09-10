import 'package:flutter/material.dart';

class myProfileProvider with ChangeNotifier {
  String _name = '';
  String _email = '';
  int _phoneNumber = 0;
  String _address = '';

  String get name => _name;
  String get email => _email;
  int get phoneNumber => _phoneNumber;
  String get address => _address;

  void updateProfile(
    int phoneNumber,
    String email, {
    required String name,
    required String emaill,
    required int phoneNumberr,
    required String address,
  }) {
    _name = name;
    _email = email;
    _phoneNumber = phoneNumber;
    _address = address;
    notifyListeners();
  }
}
