import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restorant/Bloc/profile/profile_event.dart';
import 'package:restorant/Bloc/profile/profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  ProfileBloc()
      : super(
          ProfileLoaded(
            name: '',
            email: '',
            phoneNumber: '+',
            imagePath:
                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSSNyA3c91V_dPVwyNRzNmBWc7HorGaVhUS9VEpv7NiuwshlflIQg&s&ec=121966422',
          ),
        ) {
    on<UpdateProfile>((event, emit) {
      emit(ProfileLoaded(
          name: event.name,
          email: event.email,
          phoneNumber: event.phoneNumber,
          imagePath: event.imagePath));
    });
    on<ResetProfile>((event, emit) {
      emit(ProfileLoaded(
          name: '',
          email: '',
          phoneNumber: '+',
          imagePath:
              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSSNyA3c91V_dPVwyNRzNmBWc7HorGaVhUS9VEpv7NiuwshlflIQg&s&ec=121966422'));
    });
  }
}
