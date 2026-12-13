import 'package:final_project/models/technician_model.dart';
import 'package:final_project/screens/client/requests/request_service.dart';
import 'package:flutter/material.dart';

class TechnicainProfile extends StatelessWidget{
  final TechnicianModel technician;
  TechnicainProfile({super.key,required this.technician,});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfff6f9f9),

      body: Padding(
        padding: EdgeInsets.all(20),
        child: ListView(
          children: [
        
        
        
        
        
        
        
        
        
        
        
        
            Container(
              height: 54,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xff195b66),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                    
                  Navigator.push(context, 
                  MaterialPageRoute(builder: (context) => 
                  RequestService(technician: technician,),));
                }, 
                child: Text("أطلب الأن",style: TextStyle(fontSize: 18,
                  fontWeight: FontWeight.bold,color: Colors.white,
                  ),
                ),
              )
            ),
          ],
        ),
      ),

    );
  }

}