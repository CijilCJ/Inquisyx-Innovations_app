class UserModel {
  final String id;
  final String email;
  final String username;
  final String mobileNumber;

  UserModel({
    required this.id,
    required this.email,
    required this.username,
    required this.mobileNumber,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      username: json['username'] as String,
      email: json['email'] as String,
      mobileNumber: json['mobile_number'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'email': email,
      'mobile_number': mobileNumber,
    };
  }

  UserModel copyWith({
    String? id,
    String? email,
    String? username,
    String? mobileNumber,
  }) {
    return UserModel(
      id: id ?? this.id,
      username: username ?? this.username,
      email: email ?? this.email,
      mobileNumber: mobileNumber ?? this.mobileNumber,
    );
  }
}
