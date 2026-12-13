import 'package:final_project/widgets/moving_dots.dart';
import 'package:final_project/screens/auth/start_page.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:final_project/firebase_options.dart';
import 'package:final_project/cubit/governorate_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(BlocProvider(
    create: (context) => GovernorateCubit(),
    child: MaterialApp(
      home: MyApp(),
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: GoogleFonts.cairo().fontFamily,),
    ),
  ));
}

class MyApp extends StatelessWidget{
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'إصلاحك',
      home: const SplashScreen(),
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
    Future.delayed(const Duration(seconds: 10), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const StartPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff195b66),
      appBar: AppBar(
        backgroundColor: Color(0xff195b66),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SizedBox(height: 200,),
          Container(
            width: 85,
            height: 85,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white.withOpacity(0.2), width: 1.5),
              borderRadius: BorderRadius.circular(28),
            ),
            child: Transform.flip(flipX: true,child: Icon(Icons.build_outlined,size: 40,color: Colors.white,),)
          ),
          const SizedBox(height: 20),
          const Text('إصلاحك', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          const Text('خدمات صيانة منزلية موثوقة', style: TextStyle(color: Colors.white70, fontSize: 16)),
          const SizedBox(height: 40),
          Center(
            child: MovingDots(),
          )
        ],
      ),
    );
  
  
  }

}


