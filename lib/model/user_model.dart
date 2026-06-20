class UserModel {
  final String uid;
  final String? email;
  final String? phoneNumber;

  UserModel({required this.uid, this.email, this.phoneNumber});

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      uid: json['uid'],
      email: json['email'],
      phoneNumber: json['phoneNumber'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'uid': uid, 'email': email, 'phoneNumber': phoneNumber};
  }
}
