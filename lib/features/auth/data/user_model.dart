
class UserModel {
  final String email;
  final String firstName;
  final String lastName;
  final String? university;

  UserModel({
    required this.email,
    required this.firstName,
    required this.lastName,
    this.university,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      email: json['email'] ?? '',
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'] ?? '',
      university: json['university'],
    );
  }
}


