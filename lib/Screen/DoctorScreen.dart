import 'dart:js_interop';

import 'package:doctor_app_ui/Color/colors.dart';
import 'package:flutter/material.dart';

class Doctorscreen extends StatelessWidget{
  late Map  Doctor;
   Doctorscreen({super.key,required this.Doctor});
  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> doctorBookTime = [
  {
    "name": "Dr. Ahmed Khan",
    "timeSlots": ["09:00 AM", "10:30 AM", "01:00 PM", "04:00 PM"]
  },
  {
    "name": "Dr. Sara Ali",
    "timeSlots": ["10:00 AM", "12:00 PM", "02:30 PM", "05:00 PM"]
  },
  {
    "name": "Dr. Bilal Shah",
    "timeSlots": ["09:30 AM", "11:30 AM", "03:00 PM", "06:00 PM"]
  },
  {
    "name": "Dr. Kamran Iqbal",
    "timeSlots": ["08:30 AM", "11:00 AM", "02:00 PM", "05:30 PM"]
  },
  {
    "name": "Dr. Fatima Noor",
    "timeSlots": ["10:00 AM", "01:30 PM", "03:30 PM", "07:00 PM"]
  },
  {
    "name": "Dr. Usman Riaz",
    "timeSlots": ["09:00 AM", "12:30 PM", "03:00 PM", "06:30 PM"]
  }
];
List<Map<String, dynamic>> doctorBookDate = [
  {
    "name": "Dr. Ahmed Khan",
    "dates": ["20 Mar 2026", "21 Mar 2026", "22 Mar 2026"]
  },
  {
    "name": "Dr. Sara Ali",
    "dates": ["19 Mar 2026", "21 Mar 2026", "23 Mar 2026"]
  },
  {
    "name": "Dr. Bilal Shah",
    "dates": ["20 Mar 2026", "22 Mar 2026", "24 Mar 2026"]
  },
  {
    "name": "Dr. Kamran Iqbal",
    "dates": ["18 Mar 2026", "21 Mar 2026", "25 Mar 2026"]
  },
  {
    "name": "Dr. Fatima Noor",
    "dates": ["19 Mar 2026", "22 Mar 2026", "26 Mar 2026"]
  },
  {
    "name": "Dr. Usman Riaz",
    "dates": ["20 Mar 2026", "23 Mar 2026", "27 Mar 2026"]
  }
];
     return Material(
      color:Color.fromARGB(255, 213, 239, 252),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: MediaQuery.of(context).size.height/2.5,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30)
              ),
              image: DecorationImage(image: AssetImage(Doctor['image']),fit: BoxFit.cover)
            ),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30)
              ),
                gradient: LinearGradient(colors: 
                [
                  Pcolor,
                  Pcolor.withOpacity(0.1),
                  Pcolor.withOpacity(0.11111),
                ],
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter
                )
              ),
              child: Padding(
                padding: const EdgeInsets.all(18.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          
                          
                          height: MediaQuery.of(context).size.height/18,
                          width:  MediaQuery.of(context).size.width/7,
                          decoration: BoxDecoration(
                            color: Wcolor,
                            borderRadius: BorderRadius.circular(14),
                            boxShadow: [
                              BoxShadow(
                                offset: Offset(0.3, 1),
                                color: Colors.black38,
                                blurRadius: 4,
                                spreadRadius: 2
                              )
                            ]
                    
                          ),
                          child: IconButton(onPressed: (){
                            Navigator.pop(context);
                          }, icon: Icon(Icons.arrow_back_ios_new_outlined,color: Pcolor.withOpacity(0.6),size: 35,)),
                        ),
                         Container(
                          
                          
                          height: MediaQuery.of(context).size.height/18,
                          width:  MediaQuery.of(context).size.width/7,
                          decoration: BoxDecoration(
                            color: Wcolor,
                            borderRadius: BorderRadius.circular(14),
                            boxShadow: [
                              BoxShadow(
                                offset: Offset(0.3, 1),
                                color: Colors.black38,
                                blurRadius: 4,
                                spreadRadius: 2
                              )
                            ]
                    
                          ),
                          child: IconButton(onPressed: (){
                            Navigator.pop(context);
                          }, icon: Icon(Icons.favorite_outline,color: Pcolor,size: 35,)),
                        ),
                      ],
                      
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Column(
                          children: [
                            Text('Patients',style: TextStyle(
                              fontSize: 23,
                              color: Wcolor,
                              fontWeight: FontWeight.w500,
                              letterSpacing: 1.3
                            ),),
                            Text(Doctor['patients'].toString(),style: TextStyle(
                              fontSize: 18,
                              color: Wcolor,
                              fontWeight: FontWeight.w200,
                              
                            ),),
                          ],
                        ),
                         Column(
                          children: [
                            Text('Experience',style: TextStyle(
                              fontSize: 23,
                              color: Wcolor,
                              fontWeight: FontWeight.w500,
                              letterSpacing: 1.3
                            ),),
                            Text(Doctor['experience'].toString(),style: TextStyle(
                              fontSize: 18,
                              color: Wcolor,
                              fontWeight: FontWeight.w200,
                              
                            ),),
                          ],
                        ),
                         Column(
                          children: [
                            Text('Age',style: TextStyle(
                              fontSize: 23,
                              color: Wcolor,
                              fontWeight: FontWeight.w500,
                              letterSpacing: 1.3
                            ),),
                            Text(Doctor['age'].toString(),style: TextStyle(
                              fontSize: 18,
                              color: Wcolor,
                              fontWeight: FontWeight.w200,
                              
                            ),),
                          ],
                        ),
                      ],
                    )
                  ],
                ),
                
              ),
              

            ),
            
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(5, 5, 5, 0),
                    child: Text(Doctor['name'],style: TextStyle(
                      fontSize: 29,
                      color: Pcolor,
                      fontWeight: FontWeight.bold,
                    
                    ),),
                  ),
                
              
                        
                         Padding(
               padding: const EdgeInsets.all(4.0),
               child: Text(Doctor['type'],style: TextStyle(
                fontSize: 18,
                color: Bcolor.withOpacity(0.7),
                fontWeight: FontWeight.bold,
               
                         ),),
                         ),
                         Padding(
               padding: const EdgeInsets.all(4.0),
               child: Text(Doctor['description'],style: TextStyle(
                fontSize: 15,
                color: Bcolor.withOpacity(0.5),
                fontWeight: FontWeight.bold,
                
               
                         ),
                         textAlign: TextAlign.justify,
                         ),
                         ),
                         Padding(
               padding: const EdgeInsets.all(6.0),
               child: Text('Book Time',
               style: TextStyle(
                fontSize: 20,
                color: Bcolor.withOpacity(0.8),
                fontWeight: FontWeight.bold
               ),),
                         ),
                         SizedBox(
              height: 100,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: doctorBookTime[0]['timeSlots'].length,
                itemBuilder: (context,index){
                final time=doctorBookTime[index];
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    alignment: Alignment.center,
                    
                    width: 90,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Wcolor,
                      border: Border.all(color: Pcolor.withOpacity(0.6))
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Time',style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold
                        ),),
                        Text(time['timeSlots'][index].toString(),style: TextStyle(
                          fontSize: 17
                        ),)
                      ],
                    ),
                  ),
                );
              
              
              }),
                         
                         
                         ),
              Padding(
               padding: const EdgeInsets.all(6.0),
               child: Text('Book Date',
               style: TextStyle(
                fontSize: 20,
                color: Bcolor.withOpacity(0.8),
                fontWeight: FontWeight.bold
               ),),
                         ),
                         SizedBox(
              height: 100,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: doctorBookDate[0]['dates'].length,
                itemBuilder: (context,index){
                final time=doctorBookDate[index];
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    alignment: Alignment.center,
                    
                    width: 90,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Wcolor,
                      border: Border.all(color: Pcolor.withOpacity(0.6))
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Date',style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold
                        ),),
                        Text(time['dates'][index].toString(),style: TextStyle(
                          fontSize: 14
                        ),)
                      ],
                    ),
                  ),
                );
                
              
              }),
                         
                         
                         ),
                         
                         Padding(
                           padding: const EdgeInsets.symmetric(horizontal: 20),
                           child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Pcolor,
                              elevation: 10,
                              foregroundColor: Wcolor,
                              padding: EdgeInsets.symmetric(horizontal: 60,vertical: 10),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20)
                              )
                              
                            ),
                            onPressed: (){}, child: Text('Book Appointment',style: TextStyle(
                              fontSize: 25
                            ),)),
                         )
                ]),
            )),
          
        ],
      ),
     );
  }
}