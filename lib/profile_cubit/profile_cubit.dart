import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:performance_example/profile_cubit/profile_state.dart';

class UserProfileCubit extends Cubit<UserProfileState> {
  UserProfileCubit()
    : super(
        const UserProfileState(
          name: "John Doe",
          email: "john@example.com",
          age: 25,
          profileViews: 156,
          hobbies: ["Reading", "Gaming", "Coding"],
          isOnline: true,
          lastActiveTime: "2 minutes ago",
          preferences: {"theme": "dark", "notifications": true},
        ),
      );

  void incrementProfileViews() {
    emit(state.copyWith(profileViews: state.profileViews + 1));
  }

  void updateName(String newName) {
    emit(state.copyWith(name: newName));
  }

  void updateEmail(String newEmail) {
    emit(state.copyWith(email: newEmail));
  }

  void toggleOnlineStatus() {
    emit(
      state.copyWith(
        isOnline: !state.isOnline,
        lastActiveTime: state.isOnline ? "Just now" : DateTime.now().toString(),
      ),
    );
  }

  void addHobby(String hobby) {
    final newHobbies = List<String>.from(state.hobbies)..add(hobby);
    emit(state.copyWith(hobbies: newHobbies));
  }

  void updatePreferences(String key, dynamic value) {
    final newPreferences = Map<String, dynamic>.from(state.preferences);
    newPreferences[key] = value;
    emit(state.copyWith(preferences: newPreferences));
  }
}
