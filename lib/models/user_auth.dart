class UserAuth {
  final String uid;
  final String email;
  final String password;
  final String role;

  UserAuth({
    required this.uid,
    required this.email,
    required this.password,
    required this.role,
  });

  factory UserAuth.fromJson(Map<String, dynamic> json) {
    return UserAuth(
      uid: json['uid'],
      email: json['email'],
      password: json['password'],
      role: json['Role'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'email': email,
      'password': password,
      'Role': role,
    };
  }
}
