import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:final_project/screens/client/home/home.dart';
import 'package:final_project/screens/client/register/client_register.dart';
import 'package:final_project/screens/technician/register/t04_pending_screen.dart';
import 'package:final_project/screens/technician/register/t05_rejected_screen.dart';
import 'package:final_project/screens/technician/requests/technican_requstes.dart';
import 'package:final_project/widgets/moving_dots.dart';
import 'package:final_project/screens/auth/start_page.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:final_project/firebase_options.dart';
import 'package:final_project/cubit/governorate_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(
    BlocProvider(
      create: (context) => GovernorateCubit(),
      child: MaterialApp(
        home: MyApp(),
        debugShowCheckedModeBanner: false,
        theme: ThemeData(fontFamily: GoogleFonts.cairo().fontFamily),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'إصلاحك',
      home: SplashScreen(),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
  Future.delayed(Duration(seconds: 7), () async {
    if (!mounted) return;

    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => StartPage()),
      );
      return;
    }

    final clientData = await FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .get();

    if (clientData.exists) {
      final data = clientData.data()!;

      if (data['profileComplete'] != true) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => ClientRegister()),
        );
        return;
      }

      await context.read<GovernorateCubit>().getUserData();
      await context.read<GovernorateCubit>().getAcceptedTechnicians();

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => Home()),
      );
      return;
    }

    final technicianData = await FirebaseFirestore.instance
        .collection('technicians')
        .doc(user.uid)
        .get();

    if (technicianData.exists) {
      final status = technicianData.data()!['status'];

      Widget nextPage;

      if (status == 'accepted') {
        nextPage = TechnicanRequstes();
      } else if (status == 'rejected') {
        nextPage = TechRejectedScreen();
      } else {
        nextPage = TechPendingScreen();
      }

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => nextPage),
      );
      return;
    }

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => StartPage()),
    );
  });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff195b66),
      appBar: AppBar(backgroundColor: Color(0xff195b66)),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SizedBox(height: 200),
          Container(
            width: 85,
            height: 85,
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              border: Border.all(
                color: Colors.white.withOpacity(0.2),
                width: 1.5,
              ),
              borderRadius: BorderRadius.circular(28),
            ),
            child: Transform.flip(
              flipX: true,
              child: Icon(Icons.build_outlined, size: 40, color: Colors.white),
            ),
          ),
          SizedBox(height: 20),
          Text(
            'إصلاحك',
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 10),
          Text(
            'خدمات صيانة منزلية موثوقة',
            style: TextStyle(color: Colors.white70, fontSize: 16),
          ),
          SizedBox(height: 40),
          Center(child: MovingDots()),
        ],
      ),
    );
  }
}
