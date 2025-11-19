class UserModel {
  final String username;
  final String fullName;
  final String email;
  final String token;

  UserModel({
    required this.username,
    required this.fullName,
    required this.email,
    required this.token,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      username: json['username'] ?? "",
      fullName: json['full_name'] ?? "",
      email: json['email'] ?? "",
      token: json['token'] ?? "",
    );
  }
}
