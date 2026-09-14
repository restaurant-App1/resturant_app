import 'package:flutter/material.dart';

class myProfileProvider with ChangeNotifier {
  String _name = '';
  String _email = '';
  String _phoneNumber = '';
  String _address = '';

  String get name => _name;
  String get email => _email;
  String get phoneNumber => _phoneNumber;
  String get address => _address;

  void updateProfile(
    String phoneNumber,
    String email, {
    required String name,
    required String emaill,
    required String phoneNumberr,
    required String address,
    required String savedName,
  }) {
    _name = name;
    _email = email;
    _phoneNumber = phoneNumber;
    _address = address;
    notifyListeners();
  }
}
