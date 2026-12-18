import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:final_project/models/technician_model.dart';
import 'package:final_project/models/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class Authmanagement {
  Future<void> creat_account(
    String name,
    String phone,
    String governorate,
    String city,
    String? profileImage,
    String email,
    String pass,
  ) async {
    UserCredential usercredential = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(email: email, password: pass);

    String id = usercredential.user!.uid;
    UserModel usermodel = UserModel(
      name: name,
      phone: phone,
      governorate: governorate,
      city: city,
      profileImage: profileImage,
      email: email,
      profileComplete: true,
    );
    await FirebaseFirestore.instance
        .collection("users")
        .doc(id)
        .set(usermodel.toMap());
  }

  Future<dynamic> login(
    String email,
    String pass,
    Function(bool) success,
    Function(dynamic) fail,
  ) async {
    try {
      UserCredential usercredential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: pass);

      String id = usercredential.user!.uid;
      DocumentSnapshot<Map<String, dynamic>> data = await FirebaseFirestore
          .instance
          .collection("users")
          .doc(id)
          .get();

      bool isTechnician = false;
      dynamic usermodel;

      if (data.exists) {
        usermodel = UserModel.fromMap(data.data()!);
      } else {
        data = await FirebaseFirestore.instance
            .collection("technicians")
            .doc(id)
            .get();

        if (data.exists) {
          isTechnician = true;
          usermodel = TechnicianModel.fromMap(data.data()!, data.id);
        } else {
          fail("بيانات الحساب غير موجودة");
          return null;
        }
      }

      success(isTechnician);
      return usermodel;
    } catch (e) {
      fail(e);
      return null;
    }
  }

  Reset_Password(email) {
    FirebaseAuth.instance.sendPasswordResetEmail(email: email);
  }

  loginwithgoogle() async {
    GoogleSignIn googleSignIn = GoogleSignIn.instance;
    await googleSignIn.initialize(
      serverClientId: "407896378463-bp1ebktt36be28njpv251im5vvr9e9qq.apps.googleusercontent.com",
    );
    GoogleSignInAccount googleUser = await googleSignIn.authenticate();
    GoogleSignInAuthentication googleAuth = googleUser.authentication;
    final credential = GoogleAuthProvider.credential(
      idToken: googleAuth.idToken,
    );
    return await FirebaseAuth.instance.signInWithCredential(credential);
  }

  Future<void> completeGoogleRegister(
    String name,
    String phone,
    String governorate,
    String city,
    String? profileImage,
    String email,
  ) async {
    User? user = FirebaseAuth.instance.currentUser;

    String id = user!.uid;
    UserModel usermodel = UserModel(
      name: name,
      phone: phone,
      governorate: governorate,
      city: city,
      profileImage: profileImage,
      email: email,
      profileComplete: true,
    );
    await FirebaseFirestore.instance
        .collection("users")
        .doc(id)
        .set(usermodel.toMap());
  }

  Future<bool> isProfileComplete() async {
    User? user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      return false;
    }

    DocumentSnapshot<Map<String, dynamic>> data = await FirebaseFirestore
        .instance
        .collection("users")
        .doc(user.uid)
        .get();

    if (!data.exists || data.data() == null) {
      return false;
    }

    UserModel usermodel = UserModel.fromMap(data.data()!);

    return usermodel.profileComplete;
  }

  Future<void> creat_technician_account(
    String name,
    String phone,
    String email,
    String pass,
    String? profileImage,
    String frontIdImage,
    String backIdImage,
    String specialization,
    String? otherSpecialization,
    String paymentType,
    double? hourlyPrice,
    int yearsOfExperience,
    String governorate,
    List<String> cities,
    String workDescription,
  ) async {
    UserCredential usercredential = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(email: email, password: pass);

    String id = usercredential.user!.uid;

    TechnicianModel technicianModel = TechnicianModel(
      id: id,
      name: name,
      phone: phone,
      email: email,
      profileImage: profileImage,
      frontIdImage: frontIdImage,
      backIdImage: backIdImage,
      specialization: specialization,
      otherSpecialization: otherSpecialization,
      paymentType: paymentType,
      hourlyPrice: hourlyPrice,
      yearsOfExperience: yearsOfExperience,
      governorate: governorate,
      cities: cities,
      workDescription: workDescription,
    );

    await FirebaseFirestore.instance
        .collection("technicians")
        .doc(id)
        .set(technicianModel.toMap());
  }
}
