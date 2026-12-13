import 'package:cloud_firestore/cloud_firestore.dart';

class TechnicianModel {
  final String id;
  final String name;
  final String phone;
  final String email;

  final String? profileImage;
  final String frontIdImage;
  final String backIdImage;

  final String specialization;
  final String? otherSpecialization;

  final String paymentType;
  final double? hourlyPrice;

  final int yearsOfExperience;

  final String governorate;
  final List<String> cities;

  final String workDescription;

  TechnicianModel({
    required this.id,
    required this.name,
    required this.phone,
    required this.email,
    this.profileImage,
    required this.frontIdImage,
    required this.backIdImage,
    required this.specialization,
    this.otherSpecialization,
    required this.paymentType,
    this.hourlyPrice,
    required this.yearsOfExperience,
    required this.governorate,
    required this.cities,
    required this.workDescription,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'phone': phone,
      'email': email,
      'profileImage': profileImage,
      'frontIdImage': frontIdImage,
      'backIdImage': backIdImage,
      'specialization': specialization,
      'otherSpecialization': otherSpecialization,
      'paymentType': paymentType,
      'hourlyPrice': hourlyPrice,
      'yearsOfExperience': yearsOfExperience,
      'governorate': governorate,
      'cities': cities,
      'workDescription': workDescription,
      'status': 'pending',
      'submittedAt': FieldValue.serverTimestamp(),
      'rejectionReason': '',
    };
  }

  static TechnicianModel fromMap(Map<String, dynamic> map,String id,) {
    return TechnicianModel(
      id: id,
      name: map['name'] ?? '',
      phone: map['phone'] ?? '',
      email: map['email'] ?? '',
      profileImage: map['profileImage'],
      frontIdImage: map['frontIdImage'] ?? '',
      backIdImage: map['backIdImage'] ?? '',
      specialization: map['specialization'] ?? '',
      otherSpecialization: map['otherSpecialization'],
      paymentType: map['paymentType'] ?? '',
      hourlyPrice: map['hourlyPrice']?.toDouble(),
      yearsOfExperience: map['yearsOfExperience'] ?? 0,
      governorate: map['governorate'] ?? '',
      cities: List<String>.from(map['cities'] ?? []),
      workDescription: map['workDescription'] ?? '',
    );
  }
}
