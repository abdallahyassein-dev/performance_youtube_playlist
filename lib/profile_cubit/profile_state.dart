class UserProfileState {
  final String name;
  final String email;
  final int age;
  final int profileViews;
  final List<String> hobbies;
  final bool isOnline;
  final String lastActiveTime;
  final Map<String, dynamic> preferences;

  const UserProfileState({
    required this.name,
    required this.email,
    required this.age,
    required this.profileViews,
    required this.hobbies,
    required this.isOnline,
    required this.lastActiveTime,
    required this.preferences,
  });

  UserProfileState copyWith({
    String? name,
    String? email,
    int? age,
    int? profileViews,
    List<String>? hobbies,
    bool? isOnline,
    String? lastActiveTime,
    Map<String, dynamic>? preferences,
  }) {
    return UserProfileState(
      name: name ?? this.name,
      email: email ?? this.email,
      age: age ?? this.age,
      profileViews: profileViews ?? this.profileViews,
      hobbies: hobbies ?? this.hobbies,
      isOnline: isOnline ?? this.isOnline,
      lastActiveTime: lastActiveTime ?? this.lastActiveTime,
      preferences: preferences ?? this.preferences,
    );
  }
}
