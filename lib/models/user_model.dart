class UserModel {
  String name;
  String phone;
  String governorate;
  String city;
  String email;
  String? profileImage;
  bool profileComplete;

  UserModel({
    required this.name,
    required this.phone,
    required this.governorate,
    required this.city,
    required this.email,
    this.profileImage,
    this.profileComplete = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'phone': phone,
      'governorate': governorate,
      'city': city,
      'email': email,
      'profileImage': profileImage,
      'profileComplete': profileComplete,
    };
  }

  static UserModel fromMap(Map<String, dynamic> map) {
    return UserModel(
      name: map['name'],
      phone: map['phone'],
      governorate: map['governorate'],
      city: map['city'],
      email: map['email'],
      profileImage: map['profileImage'],
      profileComplete: map['profileComplete'] ?? false,
    );
  }
}
