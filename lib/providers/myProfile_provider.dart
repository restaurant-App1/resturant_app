import 'package:flutter/material.dart';

class myProfileProvider with ChangeNotifier {
  static const String DefaultImagePath =
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSSNyA3c91V_dPVwyNRzNmBWc7HorGaVhUS9VEpv7NiuwshlflIQg&s&ec=121966422';
  static const String DefaultName = '';
  static const String DefaultEmail = '';
  static const String DefaultPhoneNumber = '+';

  String _name = DefaultName;
  String _email = DefaultEmail;
  String _phoneNumber = DefaultPhoneNumber;
  String _ImagePath = DefaultImagePath;

  String get name => _name;
  String get email => _email;
  String get phoneNumber => _phoneNumber;
  String get imagePath => _ImagePath;

  void updateProfile({
    required String name,
    required String emaill,
    required String phoneNumberr,
    String imagePath =
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSSNyA3c91V_dPVwyNRzNmBWc7HorGaVhUS9VEpv7NiuwshlflIQg&s&ec=121966422',
  }) {
    _name = name;
    _email = email;
    _phoneNumber = phoneNumber;
    _ImagePath = imagePath;
    notifyListeners();
  }

  void updateProfileImage(String imagePath) {
    _ImagePath = imagePath;
    notifyListeners();
  }

  void resetProfile() {
    _name = DefaultName;
    _email = DefaultEmail;
    _phoneNumber = DefaultPhoneNumber;
    _ImagePath = DefaultImagePath;
    notifyListeners();
  }
}
