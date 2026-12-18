import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:final_project/models/technician_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:final_project/cubit/governorate_state.dart';

class GovernorateCubit extends Cubit<GovernorateState> {
  GovernorateCubit() : super(GovernorateInitialState());

  final Map<String, List<String>> citiesByGovernorate = {
    "القاهرة": [
      "مدينة نصر",
      "مصر الجديدة",
      "المعادي",
      "حلوان",
      "المقطم",
      "التجمع الخامس",
      "الشروق",
      "بدر",
      "15 مايو",
      "السلام",
      "عين شمس",
      "المرج",
      "النزهة",
      "الزيتون",
      "المطرية",
      "الوايلي",
      "السيدة زينب",
      "وسط البلد",
    ],

    "الإسكندرية": [
      "الإسكندرية",
      "برج العرب",
      "برج العرب الجديدة",
      "العامرية",
      "المنتزه",
      "شرق الإسكندرية",
      "وسط الإسكندرية",
      "غرب الإسكندرية",
      "العجمي",
    ],

    "الجيزة": [
      "الجيزة",
      "6 أكتوبر",
      "الشيخ زايد",
      "البدرشين",
      "الصف",
      "أطفيح",
      "العياط",
      "أبو النمرس",
      "الحوامدية",
      "كرداسة",
      "أوسيم",
      "منشأة القناطر",
      "الوراق",
      "إمبابة",
      "الواحات البحرية",
    ],

    "الشرقية": [
      "الزقازيق",
      "بلبيس",
      "العاشر من رمضان",
      "منيا القمح",
      "أبو حماد",
      "فاقوس",
      "أبو كبير",
      "ههيا",
      "ديرب نجم",
      "الحسينية",
      "كفر صقر",
      "أولاد صقر",
      "الإبراهيمية",
      "القرين",
      "مشتول السوق",
      "الصالحية الجديدة",
    ],

    "الدقهلية": [
      "المنصورة",
      "طلخا",
      "ميت غمر",
      "أجا",
      "دكرنس",
      "شربين",
      "بلقاس",
      "المنزلة",
      "المطرية",
      "الجمالية",
      "السنبلاوين",
      "تمي الأمديد",
      "منية النصر",
      "بني عبيد",
      "نبروه",
      "جمصة",
      "ميت سلسيل",
      "الكردي",
    ],

    "القليوبية": [
      "بنها",
      "شبرا الخيمة",
      "قليوب",
      "القناطر الخيرية",
      "الخانكة",
      "كفر شكر",
      "طوخ",
      "قها",
      "العبور",
      "الخصوص",
      "شبين القناطر",
    ],

    "الغربية": [
      "طنطا",
      "المحلة الكبرى",
      "كفر الزيات",
      "زفتى",
      "سمنود",
      "قطور",
      "بسيون",
      "السنطة",
    ],

    "المنوفية": [
      "شبين الكوم",
      "منوف",
      "أشمون",
      "قويسنا",
      "تلا",
      "بركة السبع",
      "الباجور",
      "سرس الليان",
      "مدينة السادات",
      "الشهداء",
    ],

    "كفر الشيخ": [
      "كفر الشيخ",
      "دسوق",
      "فوه",
      "مطوبس",
      "بلطيم",
      "برج البرلس",
      "قلين",
      "سيدي سالم",
      "الرياض",
      "بيلا",
      "الحامول",
    ],

    "البحيرة": [
      "دمنهور",
      "كفر الدوار",
      "رشيد",
      "إدكو",
      "أبو حمص",
      "أبو المطامير",
      "حوش عيسى",
      "الدلنجات",
      "كوم حمادة",
      "إيتاي البارود",
      "شبراخيت",
      "الرحمانية",
      "المحمودية",
      "وادي النطرون",
      "النوبارية الجديدة",
    ],

    "دمياط": [
      "دمياط",
      "دمياط الجديدة",
      "فارسكور",
      "الزرقا",
      "كفر سعد",
      "كفر البطيخ",
      "رأس البر",
      "عزبة البرج",
      "ميت أبو غالب",
      "السرو",
    ],

    "الإسماعيلية": [
      "الإسماعيلية",
      "فايد",
      "القنطرة شرق",
      "القنطرة غرب",
      "التل الكبير",
      "أبو صوير",
      "القصاصين الجديدة",
    ],

    "بورسعيد": ["بورسعيد", "بورفؤاد"],

    "السويس": ["السويس", "الأربعين", "عتاقة", "الجناين", "فيصل"],

    "الفيوم": ["الفيوم", "سنورس", "إطسا", "طامية", "أبشواي", "يوسف الصديق"],

    "بني سويف": [
      "بني سويف",
      "الواسطى",
      "ناصر",
      "إهناسيا",
      "ببا",
      "سمسطا",
      "الفشن",
      "بني سويف الجديدة",
    ],

    "المنيا": [
      "المنيا",
      "المنيا الجديدة",
      "مغاغة",
      "بني مزار",
      "مطاي",
      "سمالوط",
      "أبو قرقاص",
      "ملوي",
      "دير مواس",
      "العدوة",
    ],

    "أسيوط": [
      "أسيوط",
      "أسيوط الجديدة",
      "ديروط",
      "القوصية",
      "منفلوط",
      "أبنوب",
      "الفتح",
      "أبو تيج",
      "الغنايم",
      "ساحل سليم",
      "البداري",
      "صدفا",
    ],

    "سوهاج": [
      "سوهاج",
      "سوهاج الجديدة",
      "أخميم",
      "أخميم الجديدة",
      "البلينا",
      "جرجا",
      "المنشأة",
      "العسيرات",
      "دار السلام",
      "طهطا",
      "طما",
      "المراغة",
      "ساقلتة",
    ],

    "قنا": [
      "قنا",
      "قنا الجديدة",
      "نجع حمادي",
      "دشنا",
      "أبو تشت",
      "فرشوط",
      "قفط",
      "قوص",
      "نقادة",
      "الوقف",
    ],

    "الأقصر": [
      "الأقصر",
      "القرنة",
      "إسنا",
      "أرمنت",
      "البياضية",
      "الزينية",
      "الطود",
    ],

    "أسوان": [
      "أسوان",
      "أسوان الجديدة",
      "دراو",
      "كوم أمبو",
      "نصر النوبة",
      "إدفو",
      "كلابشة",
      "أبو سمبل",
    ],

    "البحر الأحمر": [
      "الغردقة",
      "رأس غارب",
      "سفاجا",
      "القصير",
      "مرسى علم",
      "الشلاتين",
      "حلايب",
      "الجونة",
    ],

    "الوادي الجديد": ["الخارجة", "الداخلة", "الفرافرة", "باريس", "بلاط"],

    "مطروح": [
      "مرسى مطروح",
      "الحمام",
      "العلمين",
      "الضبعة",
      "النجيلة",
      "سيدي براني",
      "السلوم",
      "سيوة",
    ],

    "شمال سيناء": ["العريش", "بئر العبد", "الشيخ زويد", "رفح", "الحسنة", "نخل"],

    "جنوب سيناء": [
      "الطور",
      "شرم الشيخ",
      "دهب",
      "نويبع",
      "طابا",
      "أبو رديس",
      "أبو زنيمة",
      "سانت كاترين",
      "رأس سدر",
    ],
  };

  void selectGovernorate(String governorate) {
    emit(
      GovernorateUpdatedState(
        governorate: governorate,
        governorates: state.governorates,
        city: "اختر المدينة",
        cities: citiesByGovernorate[governorate] ?? [],
        selectedCities: [],
        isTermsAccepted: state.isTermsAccepted,
        ispressed: state.ispressed,
        ispressed1: state.ispressed1,
        profileImage: state.profileImage,
        isGoogleRegister: state.isGoogleRegister,
        googleName: state.googleName,
        googleEmail: state.googleEmail,
        isNewGoogleUser: state.isNewGoogleUser,
        selectedSpecialization: state.selectedSpecialization,
        selectedPaymentType: state.selectedPaymentType,
        showTermsError: state.showTermsError,
        frontIdImage: state.frontIdImage,
        backIdImage: state.backIdImage,
        userName: state.userName,
        userGovernorate: state.userGovernorate,
        userCity: state.userCity,
        acceptedTechnicians: state.acceptedTechnicians,
        filteredTechnicians: state.filteredTechnicians,
        isNearby: state.isNearby,
        selectedSortType: state.selectedSortType,
        searchQuery: state.searchQuery,
        homeSearchQuery: state.homeSearchQuery,
        visitDate: state.visitDate,
        visitTime: state.visitTime,
      ),

    );
  }

  void selectCity(String city) {
    emit(
      GovernorateUpdatedState(
        governorate: state.governorate,
        governorates: state.governorates,
        city: city,
        cities: state.cities,
        selectedCities: state.selectedCities,
        isTermsAccepted: state.isTermsAccepted,
        ispressed: state.ispressed,
        ispressed1: state.ispressed1,
        profileImage: state.profileImage,
        isGoogleRegister: state.isGoogleRegister,
        googleName: state.googleName,
        googleEmail: state.googleEmail,
        isNewGoogleUser: state.isNewGoogleUser,
        selectedSpecialization: state.selectedSpecialization,
        selectedPaymentType: state.selectedPaymentType,
        showTermsError: state.showTermsError,
        frontIdImage: state.frontIdImage,
        backIdImage: state.backIdImage,
        userName: state.userName,
        userGovernorate: state.userGovernorate,
        userCity: state.userCity,
        acceptedTechnicians: state.acceptedTechnicians,
        filteredTechnicians: state.filteredTechnicians,
        isNearby: state.isNearby,
        selectedSortType: state.selectedSortType,
        searchQuery: state.searchQuery,
        homeSearchQuery: state.homeSearchQuery,
        visitDate: state.visitDate,
        visitTime: state.visitTime,
      ),
    );
  }

  void toggleTermsAccepted(bool value) {
    emit(
      GovernorateUpdatedState(
        governorate: state.governorate,
        governorates: state.governorates,
        city: state.city,
        cities: state.cities,
        selectedCities: state.selectedCities,
        isTermsAccepted: value,
        ispressed: state.ispressed,
        ispressed1: state.ispressed1,
        profileImage: state.profileImage,
        isGoogleRegister: state.isGoogleRegister,
        googleName: state.googleName,
        googleEmail: state.googleEmail,
        isNewGoogleUser: state.isNewGoogleUser,
        selectedSpecialization: state.selectedSpecialization,
        selectedPaymentType: state.selectedPaymentType,
        showTermsError: false,
        frontIdImage: state.frontIdImage,
        backIdImage: state.backIdImage,
        userName: state.userName,
        userGovernorate: state.userGovernorate,
        userCity: state.userCity,
        acceptedTechnicians: state.acceptedTechnicians,
        filteredTechnicians: state.filteredTechnicians,
        isNearby: state.isNearby,
        selectedSortType: state.selectedSortType,
        searchQuery: state.searchQuery,
        homeSearchQuery: state.homeSearchQuery,
        visitDate: state.visitDate,
        visitTime: state.visitTime,
      ),
    );
  }

  void selectProfileImage(String imagePath) {
    emit(
      GovernorateUpdatedState(
        governorate: state.governorate,
        governorates: state.governorates,
        city: state.city,
        cities: state.cities,
        selectedCities: state.selectedCities,
        isTermsAccepted: state.isTermsAccepted,
        ispressed: state.ispressed,
        ispressed1: state.ispressed1,
        profileImage: imagePath,
        isGoogleRegister: state.isGoogleRegister,
        googleName: state.googleName,
        googleEmail: state.googleEmail,
        isNewGoogleUser: state.isNewGoogleUser,
        selectedSpecialization: state.selectedSpecialization,
        selectedPaymentType: state.selectedPaymentType,
        showTermsError: state.showTermsError,
        frontIdImage: state.frontIdImage,
        backIdImage: state.backIdImage,
        userName: state.userName,
        userGovernorate: state.userGovernorate,
        userCity: state.userCity,
        acceptedTechnicians: state.acceptedTechnicians,
        filteredTechnicians: state.filteredTechnicians,
        isNearby: state.isNearby,
        selectedSortType: state.selectedSortType,
        searchQuery: state.searchQuery,
        homeSearchQuery: state.homeSearchQuery,
        visitDate: state.visitDate,
        visitTime: state.visitTime,
      ),
    );
  }

  void visible_password(bool value) {
    emit(
      GovernorateUpdatedState(
        governorate: state.governorate,
        governorates: state.governorates,
        city: state.city,
        cities: state.cities,
        selectedCities: state.selectedCities,
        isTermsAccepted: state.isTermsAccepted,
        profileImage: state.profileImage,
        ispressed: value,
        ispressed1: state.ispressed1,
        isGoogleRegister: state.isGoogleRegister,
        googleName: state.googleName,
        googleEmail: state.googleEmail,
        isNewGoogleUser: state.isNewGoogleUser,
        selectedSpecialization: state.selectedSpecialization,
        selectedPaymentType: state.selectedPaymentType,
        showTermsError: state.showTermsError,
        frontIdImage: state.frontIdImage,
        backIdImage: state.backIdImage,
        userName: state.userName,
        userGovernorate: state.userGovernorate,
        userCity: state.userCity,
        acceptedTechnicians: state.acceptedTechnicians,
        filteredTechnicians: state.filteredTechnicians,
        isNearby: state.isNearby,
        selectedSortType: state.selectedSortType,
        searchQuery: state.searchQuery,
        homeSearchQuery: state.homeSearchQuery,
        visitDate: state.visitDate,
        visitTime: state.visitTime,
      ),
    );
  }

  void visible_password1(bool value) {
    emit(
      GovernorateUpdatedState(
        governorate: state.governorate,
        governorates: state.governorates,
        city: state.city,
        cities: state.cities,
        selectedCities: state.selectedCities,
        isTermsAccepted: state.isTermsAccepted,
        profileImage: state.profileImage,
        ispressed: state.ispressed,
        ispressed1: value,
        isGoogleRegister: state.isGoogleRegister,
        googleName: state.googleName,
        googleEmail: state.googleEmail,
        isNewGoogleUser: state.isNewGoogleUser,
        selectedSpecialization: state.selectedSpecialization,
        selectedPaymentType: state.selectedPaymentType,
        showTermsError: state.showTermsError,
        frontIdImage: state.frontIdImage,
        backIdImage: state.backIdImage,
        userName: state.userName,
        userGovernorate: state.userGovernorate,
        userCity: state.userCity,
        acceptedTechnicians: state.acceptedTechnicians,
        filteredTechnicians: state.filteredTechnicians,
        isNearby: state.isNearby,
        selectedSortType: state.selectedSortType,
        searchQuery: state.searchQuery,
        homeSearchQuery: state.homeSearchQuery,
        visitDate: state.visitDate,
        visitTime: state.visitTime,
      ),
    );
  }

  void setGoogleRegister(String name, String email, bool isNewUser) {
    emit(
      GovernorateUpdatedState(
        governorate: state.governorate,
        governorates: state.governorates,
        city: state.city,
        cities: state.cities,
        selectedCities: state.selectedCities,
        isTermsAccepted: state.isTermsAccepted,
        profileImage: state.profileImage,
        ispressed: state.ispressed,
        ispressed1: state.ispressed1,
        isGoogleRegister: true,
        googleName: name,
        googleEmail: email,
        isNewGoogleUser: isNewUser,
        selectedSpecialization: state.selectedSpecialization,
        selectedPaymentType: state.selectedPaymentType,
        showTermsError: state.showTermsError,
        frontIdImage: state.frontIdImage,
        backIdImage: state.backIdImage,
        userName: state.userName,
        userGovernorate: state.userGovernorate,
        userCity: state.userCity,
        acceptedTechnicians: state.acceptedTechnicians,
        filteredTechnicians: state.filteredTechnicians,
        isNearby: state.isNearby,
        selectedSortType: state.selectedSortType,
        searchQuery: state.searchQuery,
        homeSearchQuery: state.homeSearchQuery,
        visitDate: state.visitDate,
        visitTime: state.visitTime,
      ),
    );
  }

  void selectSpecialization(String specialization) {
    emit(
      GovernorateUpdatedState(
        governorate: state.governorate,
        governorates: state.governorates,
        city: state.city,
        cities: state.cities,
        selectedCities: state.selectedCities,
        isTermsAccepted: state.isTermsAccepted,
        ispressed: state.ispressed,
        ispressed1: state.ispressed1,
        profileImage: state.profileImage,
        isGoogleRegister: state.isGoogleRegister,
        googleName: state.googleName,
        googleEmail: state.googleEmail,
        isNewGoogleUser: state.isNewGoogleUser,
        selectedSpecialization: specialization,
        selectedPaymentType: state.selectedPaymentType,
        showTermsError: state.showTermsError,
        frontIdImage: state.frontIdImage,
        backIdImage: state.backIdImage,
        selectedSortType: state.selectedSortType,
        isNearby: state.isNearby,
        acceptedTechnicians: state.acceptedTechnicians,
        filteredTechnicians: state.filteredTechnicians,
        searchQuery: state.searchQuery,
        homeSearchQuery: state.homeSearchQuery,
        userName: state.userName,
        userGovernorate: state.userGovernorate,
        userCity: state.userCity,
        visitDate: state.visitDate,
        visitTime: state.visitTime,
      ),
    );
  }

  void selectPaymentType(String PaymentType) {
    emit(
      GovernorateUpdatedState(
        governorate: state.governorate,
        governorates: state.governorates,
        city: state.city,
        cities: state.cities,
        selectedCities: state.selectedCities,
        isTermsAccepted: state.isTermsAccepted,
        ispressed: state.ispressed,
        ispressed1: state.ispressed1,
        profileImage: state.profileImage,
        isGoogleRegister: state.isGoogleRegister,
        googleName: state.googleName,
        googleEmail: state.googleEmail,
        isNewGoogleUser: state.isNewGoogleUser,
        selectedPaymentType: PaymentType,
        selectedSpecialization: state.selectedSpecialization,
        showTermsError: state.showTermsError,
        frontIdImage: state.frontIdImage,
        backIdImage: state.backIdImage,
        userName: state.userName,
        userGovernorate: state.userGovernorate,
        userCity: state.userCity,
        acceptedTechnicians: state.acceptedTechnicians,
        filteredTechnicians: state.filteredTechnicians,
        selectedSortType: state.selectedSortType,
        isNearby: state.isNearby,
        searchQuery: state.searchQuery,
        homeSearchQuery: state.homeSearchQuery,
        visitDate: state.visitDate,
        visitTime: state.visitTime,
      ),
    );
  }

  void validateTerms() {
    emit(
      GovernorateUpdatedState(
        governorate: state.governorate,
        governorates: state.governorates,
        city: state.city,
        cities: state.cities,
        selectedCities: state.selectedCities,
        isTermsAccepted: state.isTermsAccepted,
        showTermsError: true,
        ispressed: state.ispressed,
        ispressed1: state.ispressed1,
        profileImage: state.profileImage,
        isGoogleRegister: state.isGoogleRegister,
        googleName: state.googleName,
        googleEmail: state.googleEmail,
        isNewGoogleUser: state.isNewGoogleUser,
        selectedSpecialization: state.selectedSpecialization,
        selectedPaymentType: state.selectedPaymentType,
        frontIdImage: state.frontIdImage,
        backIdImage: state.backIdImage,
        userName: state.userName,
        userGovernorate: state.userGovernorate,
        userCity: state.userCity,
        acceptedTechnicians: state.acceptedTechnicians,
        filteredTechnicians: state.filteredTechnicians,
        selectedSortType: state.selectedSortType,
        isNearby: state.isNearby,
        searchQuery: state.searchQuery,
        homeSearchQuery: state.homeSearchQuery,
        visitDate: state.visitDate,
        visitTime: state.visitTime,
      ),
    );
  }

  void selectFrontIdImage(String path) {
    emit(
      GovernorateUpdatedState(
        governorate: state.governorate,
        governorates: state.governorates,
        city: state.city,
        cities: state.cities,
        selectedCities: state.selectedCities,
        isTermsAccepted: state.isTermsAccepted,
        ispressed: state.ispressed,
        ispressed1: state.ispressed1,
        profileImage: state.profileImage,
        isGoogleRegister: state.isGoogleRegister,
        googleName: state.googleName,
        googleEmail: state.googleEmail,
        isNewGoogleUser: state.isNewGoogleUser,
        selectedSpecialization: state.selectedSpecialization,
        selectedPaymentType: state.selectedPaymentType,
        showTermsError: state.showTermsError,
        frontIdImage: path,
        backIdImage: state.backIdImage,
        userName: state.userName,
        userGovernorate: state.userGovernorate,
        userCity: state.userCity,
        acceptedTechnicians: state.acceptedTechnicians,
        filteredTechnicians: state.filteredTechnicians,
        selectedSortType: state.selectedSortType,
        isNearby: state.isNearby,
        searchQuery: state.searchQuery,
        homeSearchQuery: state.homeSearchQuery,
        visitDate: state.visitDate,
        visitTime: state.visitTime,
      ),
    );
  }

  void selectBackIdImage(String path) {
    emit(
      GovernorateUpdatedState(
        governorate: state.governorate,
        governorates: state.governorates,
        city: state.city,
        cities: state.cities,
        selectedCities: state.selectedCities,
        isTermsAccepted: state.isTermsAccepted,
        ispressed: state.ispressed,
        ispressed1: state.ispressed1,
        profileImage: state.profileImage,
        isGoogleRegister: state.isGoogleRegister,
        googleName: state.googleName,
        googleEmail: state.googleEmail,
        isNewGoogleUser: state.isNewGoogleUser,
        selectedSpecialization: state.selectedSpecialization,
        selectedPaymentType: state.selectedPaymentType,
        showTermsError: state.showTermsError,
        frontIdImage: state.frontIdImage,
        backIdImage: path,
        userName: state.userName,
        userGovernorate: state.userGovernorate,
        userCity: state.userCity,
        acceptedTechnicians: state.acceptedTechnicians,
        filteredTechnicians: state.filteredTechnicians,
        selectedSortType: state.selectedSortType,
        isNearby: state.isNearby,
        searchQuery: state.searchQuery,
        homeSearchQuery: state.homeSearchQuery,
        visitDate: state.visitDate,
        visitTime: state.visitTime,
      ),
    );
  }

  void toggleTechnicianCity(String city) {
    final selectedCities = List<String>.from(state.selectedCities);

    if (selectedCities.contains(city)) {
      selectedCities.remove(city);
    } else {
      selectedCities.add(city);
    }

    emit(
      GovernorateUpdatedState(
        governorate: state.governorate,
        governorates: state.governorates,
        city: state.city,
        cities: state.cities,
        selectedCities: selectedCities,
        isTermsAccepted: state.isTermsAccepted,
        ispressed: state.ispressed,
        ispressed1: state.ispressed1,
        profileImage: state.profileImage,
        isGoogleRegister: state.isGoogleRegister,
        googleName: state.googleName,
        googleEmail: state.googleEmail,
        isNewGoogleUser: state.isNewGoogleUser,
        selectedSpecialization: state.selectedSpecialization,
        selectedPaymentType: state.selectedPaymentType,
        showTermsError: state.showTermsError,
        frontIdImage: state.frontIdImage,
        backIdImage: state.backIdImage,
        userName: state.userName,
        userGovernorate: state.userGovernorate,
        userCity: state.userCity,
        acceptedTechnicians: state.acceptedTechnicians,
        filteredTechnicians: state.filteredTechnicians,
        selectedSortType: state.selectedSortType,
        isNearby: state.isNearby,
        searchQuery: state.searchQuery,
        homeSearchQuery: state.homeSearchQuery,
        visitDate: state.visitDate,
        visitTime: state.visitTime,
      ),
    );
  }

  Future<void> getUserData() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;

    try {
      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .get();

      final data = doc.data();
      if (data == null) return;

      final name = data['name'] as String? ?? '';
      final governorate = data['governorate'] as String? ?? '';
      final city = data['city'] as String? ?? '';
      emit(
        GovernorateUpdatedState(
          governorate: state.governorate,
          governorates: state.governorates,
          city: state.city,
          cities: state.cities,
          selectedCities: state.selectedCities,

          userName: name,
          userGovernorate: governorate,
          userCity: city,

          isTermsAccepted: state.isTermsAccepted,
          ispressed: state.ispressed,
          ispressed1: state.ispressed1,
          profileImage: state.profileImage,
          isGoogleRegister: state.isGoogleRegister,
          googleName: state.googleName,
          googleEmail: state.googleEmail,
          isNewGoogleUser: state.isNewGoogleUser,
          selectedPaymentType: state.selectedPaymentType,
          showTermsError: state.showTermsError,
          frontIdImage: state.frontIdImage,
          backIdImage: state.backIdImage,

          acceptedTechnicians: state.acceptedTechnicians,
          filteredTechnicians: state.filteredTechnicians,

          selectedSpecialization: state.selectedSpecialization,
          selectedSortType: state.selectedSortType,
          isNearby: state.isNearby,
          searchQuery: state.searchQuery,
          homeSearchQuery: state.homeSearchQuery,

          visitDate: state.visitDate,
          visitTime: state.visitTime,
        ),
      );
    } catch (e) {
      debugPrint('Error getting user data: $e');
    }
  }

  Future<void> getAcceptedTechnicians() async {
    try {
      final snapshot = await FirebaseFirestore.instance
          .collection('technicians')
          .where('status', isEqualTo: 'accepted')
          .get();

      final technicians = snapshot.docs.map((doc) {
        return TechnicianModel.fromMap(doc.data(), doc.id);
      }).toList();
    emit(
      GovernorateUpdatedState(
        governorate: state.governorate,
        governorates: state.governorates,
        city: state.city,
        cities: state.cities,
        selectedCities: state.selectedCities,
        isTermsAccepted: state.isTermsAccepted,
        ispressed: state.ispressed,
        ispressed1: state.ispressed1,
        profileImage: state.profileImage,
        isGoogleRegister: state.isGoogleRegister,
        googleName: state.googleName,
        googleEmail: state.googleEmail,
        isNewGoogleUser: state.isNewGoogleUser,
        selectedPaymentType: state.selectedPaymentType,
        showTermsError: state.showTermsError,
        frontIdImage: state.frontIdImage,
        backIdImage: state.backIdImage,
        userName: state.userName,
        userGovernorate: state.userGovernorate,
        userCity: state.userCity,
        acceptedTechnicians: technicians,
        filteredTechnicians: technicians,
        selectedSpecialization: state.selectedSpecialization,
        selectedSortType: state.selectedSortType,
        isNearby: state.isNearby,
        searchQuery: state.searchQuery,
        homeSearchQuery: state.homeSearchQuery,
        visitDate: state.visitDate,
        visitTime: state.visitTime,
      ),
    );
    } catch (e) {
      debugPrint('Error getting accepted technicians: $e');
    }
  }

  void changeLocationFilter(bool value) {
    emit(
      GovernorateUpdatedState(
        governorate: state.governorate,
        governorates: state.governorates,
        city: state.city,
        cities: state.cities,
        selectedCities: state.selectedCities,
        isTermsAccepted: state.isTermsAccepted,
        ispressed: state.ispressed,
        ispressed1: state.ispressed1,
        profileImage: state.profileImage,
        isGoogleRegister: state.isGoogleRegister,
        googleName: state.googleName,
        googleEmail: state.googleEmail,
        isNewGoogleUser: state.isNewGoogleUser,
        selectedPaymentType: state.selectedPaymentType,
        showTermsError: state.showTermsError,
        frontIdImage: state.frontIdImage,
        backIdImage: state.backIdImage,
        isNearby: value,
        userName: state.userName,
        userGovernorate: state.userGovernorate,
        userCity: state.userCity,
        acceptedTechnicians: state.acceptedTechnicians,
        filteredTechnicians: state.filteredTechnicians,
        searchQuery: state.searchQuery,
        homeSearchQuery: state.homeSearchQuery,
        selectedSpecialization: state.selectedSpecialization,
        selectedSortType: state.selectedSortType,
        visitDate: state.visitDate,
        visitTime: state.visitTime,
      ),
    );
  }

  void changeSortType(String value) {
    emit(
      GovernorateUpdatedState(
        governorate: state.governorate,
        governorates: state.governorates,
        city: state.city,
        cities: state.cities,
        selectedCities: state.selectedCities,
        isTermsAccepted: state.isTermsAccepted,
        ispressed: state.ispressed,
        ispressed1: state.ispressed1,
        profileImage: state.profileImage,
        isGoogleRegister: state.isGoogleRegister,
        googleName: state.googleName,
        googleEmail: state.googleEmail,
        isNewGoogleUser: state.isNewGoogleUser,
        selectedPaymentType: state.selectedPaymentType,
        showTermsError: state.showTermsError,
        frontIdImage: state.frontIdImage,
        backIdImage: state.backIdImage,
        selectedSpecialization: state.selectedSpecialization,
        isNearby: state.isNearby,
        selectedSortType: value,
        acceptedTechnicians: state.acceptedTechnicians,
        filteredTechnicians: state.filteredTechnicians,
        searchQuery: state.searchQuery,
        homeSearchQuery: state.homeSearchQuery,
        userName: state.userName,
        userGovernorate: state.userGovernorate,
        userCity: state.userCity,
        visitDate: state.visitDate,
        visitTime: state.visitTime,
      ),
    );
  }

  List<TechnicianModel> getFilteredTechnicians() {
    List<TechnicianModel> technicians = List.from(state.acceptedTechnicians);
    if (state.searchQuery.isNotEmpty) {
      technicians = technicians.where((technician) {
        return technician.name.toLowerCase().contains(
          state.searchQuery.toLowerCase(),
        );
      }).toList();
    }

    if (state.selectedSpecialization != 'كل الخدمات' &&
        state.selectedSpecialization.isNotEmpty) {
      technicians = technicians.where((technician) {
        if (state.selectedSpecialization == 'خدمات اخرى') {
          return technician.specialization == 'خدمات اخرى';
        }

        return technician.specialization == state.selectedSpecialization;
      }).toList();
    }

    if (state.isNearby) {
      technicians = technicians.where((technician) {
        return technician.governorate == state.userGovernorate &&
            technician.cities.contains(state.userCity);
      }).toList();
    }

    if (state.selectedSortType == 'lowestPrice') {
      technicians.sort((a, b) {
        return (a.hourlyPrice ?? double.infinity).compareTo(
          b.hourlyPrice ?? double.infinity,
        );
      });
    }

    return technicians;
  }

  void selectDate(DateTime date) {
    emit(
      GovernorateUpdatedState(
        governorates: state.governorates,
        governorate: state.governorate,
        city: state.city,
        cities: state.cities,
        selectedCities: state.selectedCities,
        visitDate: DateTime(date.year, date.month, date.day),
        visitTime: null,
        isTermsAccepted: state.isTermsAccepted,
        ispressed: state.ispressed,
        ispressed1: state.ispressed1,
        profileImage: state.profileImage,
        isGoogleRegister: state.isGoogleRegister,
        googleName: state.googleName,
        googleEmail: state.googleEmail,
        isNewGoogleUser: state.isNewGoogleUser,
        selectedPaymentType: state.selectedPaymentType,
        showTermsError: state.showTermsError,
        frontIdImage: state.frontIdImage,
        backIdImage: state.backIdImage,
        selectedSpecialization: state.selectedSpecialization,
        selectedSortType: state.selectedSortType,
        isNearby: state.isNearby,
        searchQuery: state.searchQuery,
        homeSearchQuery: state.homeSearchQuery,
        userName: state.userName,
        userGovernorate: state.userGovernorate,
        userCity: state.userCity,
        acceptedTechnicians: state.acceptedTechnicians,
        filteredTechnicians: state.filteredTechnicians,
      ),
    );
  }

  String? selectTime(TimeOfDay time) {
    if (state.visitDate == null) {
      return "يرجى اختيار يوم الزيارة الأول";
    }

    final now = DateTime.now();

    final selectedDateTime = DateTime(
      state.visitDate!.year,
      state.visitDate!.month,
      state.visitDate!.day,
      time.hour,
      time.minute,
    );

    final startTime = DateTime(
      state.visitDate!.year,
      state.visitDate!.month,
      state.visitDate!.day,
      9,
    );

    final endTime = DateTime(
      state.visitDate!.year,
      state.visitDate!.month,
      state.visitDate!.day,
      22,
    );

    final minimumTime = now.add(const Duration(hours: 2));

    if (selectedDateTime.isBefore(startTime) ||
        selectedDateTime.isAfter(endTime)) {
      return "ميعاد الزيارة يجب أن يكون من 9 صباحًا إلى 10 مساءً";
    }

    if (selectedDateTime.isBefore(minimumTime)) {
      return "يجب اختيار موعد بعد ساعتين على الأقل من الوقت الحالي";
    }

    emit(
      GovernorateUpdatedState(
        governorates: state.governorates,
        governorate: state.governorate,
        city: state.city,
        cities: state.cities,
        selectedCities: state.selectedCities,
        visitDate: state.visitDate,
        visitTime: time,
        isTermsAccepted: state.isTermsAccepted,
        ispressed: state.ispressed,
        ispressed1: state.ispressed1,
        profileImage: state.profileImage,
        isGoogleRegister: state.isGoogleRegister,
        googleName: state.googleName,
        googleEmail: state.googleEmail,
        isNewGoogleUser: state.isNewGoogleUser,
        selectedPaymentType: state.selectedPaymentType,
        showTermsError: state.showTermsError,
        frontIdImage: state.frontIdImage,
        backIdImage: state.backIdImage,
        selectedSpecialization: state.selectedSpecialization,
        selectedSortType: state.selectedSortType,
        isNearby: state.isNearby,
        searchQuery: state.searchQuery,
        homeSearchQuery: state.homeSearchQuery,
        userName: state.userName,
        userGovernorate: state.userGovernorate,
        userCity: state.userCity,
        acceptedTechnicians: state.acceptedTechnicians,
        filteredTechnicians: state.filteredTechnicians,
      ),
    );

    return null;
  }

  void searchTechnicians(String query) {
    final searchText = query.trim().toLowerCase();

    emit(
      GovernorateUpdatedState(
        governorate: state.governorate,
        governorates: state.governorates,
        city: state.city,
        cities: state.cities,
        selectedCities: state.selectedCities,
        isTermsAccepted: state.isTermsAccepted,
        ispressed: state.ispressed,
        ispressed1: state.ispressed1,
        profileImage: state.profileImage,
        isGoogleRegister: state.isGoogleRegister,
        googleName: state.googleName,
        googleEmail: state.googleEmail,
        isNewGoogleUser: state.isNewGoogleUser,
        selectedPaymentType: state.selectedPaymentType,
        showTermsError: state.showTermsError,
        frontIdImage: state.frontIdImage,
        backIdImage: state.backIdImage,
        selectedSpecialization: state.selectedSpecialization,
        selectedSortType: state.selectedSortType,
        isNearby: state.isNearby,
        searchQuery: searchText,
        homeSearchQuery: state.homeSearchQuery,
        userName: state.userName,
        userGovernorate: state.userGovernorate,
        userCity: state.userCity,
        acceptedTechnicians: state.acceptedTechnicians,
        filteredTechnicians: state.filteredTechnicians,
        visitDate: state.visitDate,
        visitTime: state.visitTime,
      ),
    );
  }

  void searchHome(String query) {
    final searchText = query.trim().toLowerCase();

    final filteredTechnicians = state.acceptedTechnicians.where((technician) {
      return technician.name.toLowerCase().contains(searchText);
    }).toList();

    emit(
      GovernorateUpdatedState(
        governorate: state.governorate,
        governorates: state.governorates,
        city: state.city,
        cities: state.cities,
        selectedCities: state.selectedCities,
        isTermsAccepted: state.isTermsAccepted,
        ispressed: state.ispressed,
        ispressed1: state.ispressed1,
        profileImage: state.profileImage,
        isGoogleRegister: state.isGoogleRegister,
        googleName: state.googleName,
        googleEmail: state.googleEmail,
        isNewGoogleUser: state.isNewGoogleUser,
        selectedPaymentType: state.selectedPaymentType,
        showTermsError: state.showTermsError,
        frontIdImage: state.frontIdImage,
        backIdImage: state.backIdImage,
        userName: state.userName,
        userGovernorate: state.userGovernorate,
        userCity: state.userCity,
        acceptedTechnicians: state.acceptedTechnicians,
        filteredTechnicians: searchText.isEmpty
            ? state.acceptedTechnicians
            : filteredTechnicians,
        homeSearchQuery: searchText,
        searchQuery: state.searchQuery,
        selectedSpecialization: state.selectedSpecialization,
        selectedSortType: state.selectedSortType,
        isNearby: state.isNearby,
        visitDate: state.visitDate,
        visitTime: state.visitTime,
      ),
    );
  }
}
