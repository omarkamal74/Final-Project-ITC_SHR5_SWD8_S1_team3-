
import 'package:final_project/screens/auth/login.dart';
import 'package:flutter/material.dart';
import 'package:final_project/screens/auth/role_page.dart';

class StartPage extends StatelessWidget {
  const StartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfff6f9f9),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              SizedBox(height: 45),
              Text(
                'صيانة بيتك بقت أسهل',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),


              Text(
                'كل اللي تحتاجه لصيانة بيتك في مكان واحد',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                ),
              ),

              Spacer(),


              SizedBox(
                width: 250,
                height: 190,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Positioned(
                      bottom: 0,
                      child: Icon(
                        Icons.home_outlined,
                        size: 230,
                        color: Color(0xffD8EEEE),
                      ),
                    ),

                    Positioned(
                      left: 65,
                      top: 50,
                      child: Transform.rotate(
                        angle: -0.10,
                        child: Icon(
                          Icons.build,
                          size: 95,
                          color: Color(0xff195b66),
                        ),
                      ),
                    ),

                    Positioned(
                      right: 65,
                      top: 50,
                      child: Transform.rotate(
                        angle: 1.60,
                        child: Icon(
                          Icons.build,
                          size: 95,
                          color: Color(0xff195b66),
                        ),
                      ),
                    ),
                  ],
                ),
              ),


              Spacer(),

              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xff195b66),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => RolePage(),
                      ),
                    );
                  },
                  child: Text(
                    'ابدأ الآن',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 14),

              SizedBox(
                width: double.infinity,
                height: 56,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Color(0xff195b66),
                    side: const BorderSide(
                      color: Color(0xff195b66),
                      width: 1.3,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Login(),
                      ),
                    );
                  },
                  child: Text(
                    'عندي حساب',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
