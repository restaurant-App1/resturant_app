abstract class ProfileState {}

class ProfileLoaded extends ProfileState {
  final String name;
  final String email;
  final String phoneNumber;
  final String imagePath;

  ProfileLoaded({
    required this.name,
    required this.email,
    required this.phoneNumber,
    required this.imagePath,
  });
}
