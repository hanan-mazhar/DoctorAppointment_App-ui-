import 'package:doctor_app_ui/Color/colors.dart';
import 'package:doctor_app_ui/Screen/Homescreen.dart';
import 'package:flutter/material.dart';

class Welcomescreen extends StatelessWidget{
  const Welcomescreen({super.key});
  @override
  Widget build(BuildContext context) {
     return Material(
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [
            Pcolor.withOpacity(0.5),
            Pcolor

          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomCenter
          )
        ),
        child: Center(
          
          child: Column(
            children: [



             image(),
             Content(),
             ButtonN(context),
             heart()














              
            ],
          ),
        )
      ),

     );
  }

Widget image(){
  return Padding(
                padding: const EdgeInsets.fromLTRB(50,50,50,28),
                child: Image.asset('assets/images/person.png',fit: BoxFit.cover,height: 280,),
              );
}

Widget Content(){
  return Expanded(child: Column(
    children: [
      Text('Doctors Online',style: TextStyle(
        fontSize: 30,
        color: Wcolor,
        fontWeight: FontWeight.bold,

      ),),
      Text('Appoint Your Doctor Here!',style: TextStyle(
        fontSize: 20,
        color: Wcolor.withOpacity(0.7),
        letterSpacing: 2
      ),)
    ],
  ));
}

Widget ButtonN(BuildContext context){
  return InkWell(
    onTap: () {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Homescreen()));
      
    },
    child: Padding(
      padding: const EdgeInsets.only(bottom: 45),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 30,vertical: 10),
        decoration: BoxDecoration(color: Colors.white,
        boxShadow: [
          BoxShadow(
            offset: Offset(0.2, 1.2),
            color: Colors.blueGrey.withOpacity(0.7),
            spreadRadius: 4,
            blurRadius: 6
          )
        ],
        borderRadius: BorderRadius.circular(15)),
        child: Text('Lets Go',style: TextStyle(
          fontSize: 25,
          color: Pcolor,
          fontWeight: FontWeight.bold
        ),),
        
      
      ),
    ),
  );
}

Widget heart(){
  return 
   Padding(
     padding: const EdgeInsets.all(20.0),
     child: Opacity(
      opacity: 0.7777,
       child: Image.asset('assets/images/heartbeat.png',
       scale: 2,
       fit: BoxFit.cover,
       
       
        
         
         
         ),
     ),
   );
}
}