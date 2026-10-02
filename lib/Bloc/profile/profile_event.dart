abstract class ProfileEvent {}

class UpdateProfile extends ProfileEvent {
  final String name;
  final String email;
  final String phoneNumber;
  final String imagePath;
  UpdateProfile(
      {required this.name,
      required this.email,
      required this.phoneNumber,
      required this.imagePath});
}

class ResetProfile extends ProfileEvent {}
