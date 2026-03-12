import 'package:doctor_app_ui/Color/colors.dart';
import 'package:doctor_app_ui/Screen/DoctorScreen.dart';
import 'package:flutter/material.dart';

class Homescreen extends StatelessWidget{
  const Homescreen({super.key});
  @override
  Widget build(BuildContext context) {
     return Scaffold(
      body:  Container(
        height: MediaQuery.of(context).size.height,
        width:  MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 233, 223, 223)
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Stack(
              children: [
                Container(
                  height: MediaQuery.of(context).size.height/3.8,
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                    color: Pcolor,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(30),
                      bottomRight: Radius.circular(30)
                    ),
                    boxShadow: [
                      BoxShadow(
                        offset: Offset(0, 1.3),
                        color: Colors.black38,
                        spreadRadius: 5,
                        blurRadius: 6,
                      )
                    ]
                  ),
                  child:Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                            
                    children: [
                      HeaderIcons(context),
                      HeaderText(),


                      
                      
                       
                      
                      
                  
                    ],
                  ),
                ),
                Searchbar(context),
                
               
               
              ],
            ),
            Expanded(child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text1(),
                  CategorySection(),
                  Text2(),
                  DoctorsList()
                  
                ],
              ),
            ))
          ],
        ),
        
      ),
      bottomNavigationBar: CustomBottomNavBar(),
      
      
      );
      
      
      }

Widget Text1(){
  return Text('Categories',style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                    
                  ),);
}
Widget Text2(){
  return Transform.translate(
    offset: Offset(0,-280 ),
    child: Text('Recomended Doctors',style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                      
                    ),),
  );
}     
Widget HeaderIcons(BuildContext context){
  return Padding(
                    padding: const EdgeInsets.all(17.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          height: MediaQuery.of(context).size.height/(14),
                          width: MediaQuery.of(context).size.width/6.8,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            color: Colors.transparent,
                            border: Border.all(color: Wcolor,width: 3)
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(30),
                            child: Image.asset('assets/images/Profile.png',fit: BoxFit.cover)),
                        ),
                        Icon(Icons.notifications_outlined,size: 37,color: Wcolor,)
                    
                      ],
                    ),
                  );
} 

Widget HeaderText(){
  return Expanded(child: Padding(
    padding: const EdgeInsets.all(8.0),
    child: Column(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Welcome!',
            style: TextStyle(
              fontSize: 20,
              letterSpacing: 3,
              color: Wcolor,
              fontWeight: FontWeight.bold
        
            ),),
            Text('Your Health is Our First Priority ',
            style: TextStyle(
              fontSize: 20,
              letterSpacing: 1,
              color: Wcolor,
              fontWeight: FontWeight.bold
        
            ),)

          ],
        ),
      ],
    ),
  ));
}
Widget Searchbar(BuildContext context){
  return  Align(
              alignment: Alignment.topCenter,
              
              child: Padding(
                padding: const EdgeInsets.only(top: 193.0),
                child: Container(
                  height: 50,
                  width: MediaQuery.of(context).size.width/1.2,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Wcolor,
                    border: Border.all(color: Bcolor.withOpacity(0.1)),
                    boxShadow: [
                      BoxShadow(
                        offset: Offset(0.4, 1),
                        color: Colors.black26,
                        spreadRadius: 4,
                        blurRadius: 6
                      )
                    ]
                  ),
                  child: TextFormField(
                    decoration: InputDecoration(
                      label: Text('Search Your Favourite Doctor...',style: TextStyle(
                        fontSize: 15,
                        color: Colors.black54
                      ),),
                      border: InputBorder.none,
                      prefixIcon: Icon(Icons.search,color: Colors.black54,)
                    ),
                  ),
                ),
              ),
            );
}

Widget CategorySection()
{
  List<Map<String, dynamic>> doctorCategories = [
 
  {"name": "Gener", "icon": Icons.local_hospital}, // General Doctor
  {"name": "Denti", "icon": Icons.healing},        // Dentist
  {"name": "Heart", "icon": Icons.favorite},       // Heart Specialist
  {"name": "Eyes", "icon": Icons.remove_red_eye},  // Eye Specialist
  {"name": "Child", "icon": Icons.child_care},    // Child Specialist
  {"name": "Neuro", "icon": Icons.psychology},    // Neurologist
  {"name": "Ortho", "icon": Icons.accessibility_new}, // Orthopedic
  {"name": "Derma", "icon": Icons.spa},           // Dermatologist
  {"name": "Pharm", "icon": Icons.local_pharmacy},// Pharmacy
];
  return SizedBox(height: 400,
  child: ListView.builder(
    scrollDirection: Axis.horizontal,
    itemCount: doctorCategories.length,
    itemBuilder: (context,index){
    final Category=doctorCategories[index];
    return Padding(
      padding: const EdgeInsets.only(right: 2,top: 13),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        
        children: [
          Container(
            alignment: Alignment.center,
            height: MediaQuery.of(context).size.height/13,
            width: MediaQuery.of(context).size.width/5,

          
            decoration: BoxDecoration(
              border: Border.all(color: Pcolor.withOpacity(0.7)),
              shape: BoxShape.circle,
              color: Colors.white
            ),
            child: Icon(Category['icon'],size: 30,color: Pcolor,),
          ),
          Text(Category['name'],style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold
          ),)
        ],
      ),
    );
  
  
  }),
  );
}

Widget DoctorsList() {
  List<Map<String, dynamic>> doctors =[
  {
    "image": "assets/images/D1.jpg",
    "name": "Dr. Ahmed Khan",
    "rating": 4.8,
    "type": "Cardiologist",
    "gender": "Male",
    "age": 48,
    "experience": "20 Years",
    "patients": 3200,
    "description": "Experienced cardiologist specializing in heart diseases, hypertension, and preventive cardiac care. Known for accurate diagnosis and patient-friendly consultations."
  },
  {
    "image": "assets/images/D2.jpg",
    "name": "Dr. Sara Ali",
    "rating": 4.5,
    "type": "Dentist",
    "gender": "Female",
    "age": 38,
    "experience": "12 Years",
    "patients": 2100,
    "description": "Professional dentist with expertise in cosmetic dentistry, teeth whitening, and painless root canal treatments."
  },
  {
    "image": "assets/images/D3.jpg",
    "name": "Dr. Bilal Shah",
    "rating": 4.6,
    "type": "Neurologist",
    "gender": "Male",
    "age": 45,
    "experience": "17 Years",
    "patients": 2800,
    "description": "Neurologist specializing in brain and nervous system disorders including migraines, epilepsy, and stroke management."
  },
  {
    "image": "assets/images/D4.jpg",
    "name": "Dr. Kamran Iqbal",
    "rating": 4.7,
    "type": "Orthopedic",
    "gender": "Male",
    "age": 50,
    "experience": "22 Years",
    "patients": 3500,
    "description": "Orthopedic surgeon focused on bone, joint, and sports injury treatments with advanced surgical techniques."
  },
  {
    "image": "assets/images/D5.jpg",
    "name": "Dr. Fatima Noor",
    "rating": 4.9,
    "type": "Dermatologist",
    "gender": "Female",
    "age": 40,
    "experience": "15 Years",
    "patients": 3000,
    "description": "Dermatologist specializing in skin care, acne treatment, anti-aging solutions, and laser procedures."
  },
  {
    "image": "assets/images/D6.jpg",
    "name": "Dr. Usman Riaz",
    "rating": 4.4,
    "type": "Pediatrician",
    "gender": "Male",
    "age": 42,
    "experience": "16 Years",
    "patients": 2700,
    "description": "Pediatrician dedicated to child health, vaccinations, and growth monitoring with a gentle approach toward kids."
  }
];

  // Removed Expanded because this widget is inside SingleChildScrollView
  return Transform.translate(
    offset: Offset(0, -280),
    child: SizedBox(
      height: 300, // fixed height for horizontal scrolling
      child: ListView.builder(
        scrollDirection: Axis.horizontal, // horizontal scrolling
        itemCount: doctors.length,
        itemBuilder: (context, index) {
          final doctor = doctors[index];
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: InkWell(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>Doctorscreen(Doctor: doctor,)));
                
                
              },
              child: Container(
                width: 200,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 5,
                      offset: Offset(2, 2),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.asset(
                        doctor['image'],
                        height: 120,
                        width: 140,
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      doctor['name'],
                      style: TextStyle(fontWeight: FontWeight.bold,
                      fontSize: 20,
                      color: Pcolor
                      ),
                      textAlign: TextAlign.center,
                    ),
                    Text(
                      doctor['type'],
                      style: TextStyle(color: Colors.grey[700]),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.star, color: Colors.amber, size: 16),
                        SizedBox(width: 4),
                        Text(doctor['rating'].toString()),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    ),
  );
}
      
      }

class CustomBottomNavBar extends StatefulWidget {
  const CustomBottomNavBar({super.key});

  @override
  State<CustomBottomNavBar> createState() => _CustomBottomNavBarState();
}

class _CustomBottomNavBarState extends State<CustomBottomNavBar> {
  int selectedIndex = 0; // internal state

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> items = [
      {"icon": Icons.home, "label": "Home"},
      {"icon": Icons.search, "label": "Search"},
      {"icon": Icons.favorite, "label": "Favorites"},
      {"icon": Icons.person, "label": "Profile"},
    ];

    return Container(
      height: 70,
      margin: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(items.length, (index) {
          final item = items[index];
          bool isSelected = selectedIndex == index;

          return GestureDetector(
            onTap: () {
              setState(() {
                selectedIndex = index;
              });

              // Direct action on tap, e.g., navigation or print
              print("Selected: ${item['label']}");
            },
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  item['icon'],
                  size: isSelected ? 30 : 24,
                  color: isSelected ? Colors.blue : Colors.grey,
                ),
                Text(
                  item['label'],
                  style: TextStyle(
                    fontSize: isSelected ? 14 : 12,
                    color: isSelected ? Colors.blue : Colors.grey,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}