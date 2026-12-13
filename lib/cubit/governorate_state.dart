import 'package:final_project/models/technician_model.dart';
import 'package:flutter/material.dart';

abstract class GovernorateState {
  final String governorate;
  final List<String> governorates;

  final String city;
  final List<String> cities;

  final List<String> selectedCities;

  final bool isTermsAccepted;
  final String? profileImage;
  final bool ispressed;
  final bool ispressed1;

  final bool isGoogleRegister;
  final String googleName;
  final String googleEmail;
  final bool isNewGoogleUser;
  final String selectedPaymentType;
  final bool showTermsError;

  String? frontIdImage;
  String? backIdImage;

  final String userName;
  final String userGovernorate;
  final String userCity; 
  final List<TechnicianModel> acceptedTechnicians; 

  final bool isNearby;
  final String selectedSortType;
  final String selectedSpecialization;
  
  final String searchQuery;
  final String homeSearchQuery;
  final List<TechnicianModel> filteredTechnicians;

  final DateTime? visitDate;
  final TimeOfDay? visitTime;
  GovernorateState({
    required this.governorate,
    required this.governorates,
    required this.city,
    required this.cities,
    this.selectedCities = const [],
    this.isTermsAccepted = false,
    this.profileImage,
    this.ispressed = false,
    this.ispressed1 = false,
    this.isGoogleRegister = false,
    this.googleName = "",
    this.googleEmail = "",
    this.isNewGoogleUser = false,
    this.selectedSpecialization = "",
    this.selectedPaymentType = "",
    this.showTermsError = false,
    this.frontIdImage,
    this.backIdImage,
    this.userName = '',
    this.userGovernorate = '',
    this.userCity = '',
    this.acceptedTechnicians = const [],
    this.isNearby = false,
    this.selectedSortType = 'all',
    this.visitDate,
    this.visitTime,
    this.searchQuery = '',
    this.filteredTechnicians = const [],
    this.homeSearchQuery = '',
    
  });
}

class GovernorateInitialState extends GovernorateState {
  GovernorateInitialState()
      : super(
          governorate: "اختر المحافظة",
          governorates: [
            "القاهرة",
            "الجيزة",
            "الإسكندرية",
            "الشرقية",
            "الدقهلية",
            "القليوبية",
            "الغربية",
            "المنوفية",
            "البحيرة",
            "كفر الشيخ",
            "دمياط",
            "بورسعيد",
            "الإسماعيلية",
            "السويس",
            "شمال سيناء",
            "جنوب سيناء",
            "الفيوم",
            "بني سويف",
            "المنيا",
            "أسيوط",
            "سوهاج",
            "قنا",
            "الأقصر",
            "أسوان",
            "البحر الأحمر",
            "الوادي الجديد",
            "مطروح",
          ],
          city: "اختر المدينة",
          cities: [],
          selectedCities: [],
        );
}

class GovernorateUpdatedState extends GovernorateState {
  GovernorateUpdatedState({
    required super.governorate,
    required super.governorates,
    required super.city,
    required super.cities,
    super.selectedCities,
    super.isTermsAccepted,
    super.profileImage,
    super.ispressed,
    super.ispressed1,
    super.isGoogleRegister,
    super.googleName,
    super.googleEmail,
    super.isNewGoogleUser,
    super.selectedSpecialization,
    super.selectedPaymentType,
    super.showTermsError,
    super.backIdImage,
    super.frontIdImage,
    super.userName,
    super.userCity,
    super.userGovernorate,
    super.acceptedTechnicians,
    super.isNearby,
    super.selectedSortType,
    super.visitDate,
    super.visitTime,
    super.searchQuery,
    super.filteredTechnicians,
    super.homeSearchQuery,
  });
}
