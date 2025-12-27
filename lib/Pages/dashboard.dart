import 'package:first_project/Pages/add_product.dart';
import 'package:first_project/Pages/default_data.dart';

import 'package:flutter/material.dart';



//Dashboard


// ignore: must_be_immutable
class Dashboard extends StatelessWidget {
   Dashboard({super.key});


  var MyItems = [
    {"img":"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTKAnJBLoateus3Cje0OaTjay2CdUktxDHUww&s", "title": "Cloths"},
    {"img":"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTKAnJBLoateus3Cje0OaTjay2CdUktxDHUww&s", "title": "Devices"},
    {"img":"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTKAnJBLoateus3Cje0OaTjay2CdUktxDHUww&s", "title": "Electornics"},
    {"img":"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTKAnJBLoateus3Cje0OaTjay2CdUktxDHUww&s", "title": "Food"},
    {"img":"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTKAnJBLoateus3Cje0OaTjay2CdUktxDHUww&s", "title": "Sports"},
    {"img":"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTKAnJBLoateus3Cje0OaTjay2CdUktxDHUww&s", "title": "Books"},
    {"img":"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTKAnJBLoateus3Cje0OaTjay2CdUktxDHUww&s", "title": "Cloths"},
    {"img":"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTKAnJBLoateus3Cje0OaTjay2CdUktxDHUww&s", "title": "Cloths"},
    {"img":"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTKAnJBLoateus3Cje0OaTjay2CdUktxDHUww&s", "title": "Cloths"},
    {"img":"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTKAnJBLoateus3Cje0OaTjay2CdUktxDHUww&s", "title": "Cloths"},
    {"img":"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTKAnJBLoateus3Cje0OaTjay2CdUktxDHUww&s", "title": "Cloths"},
    {"img":"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTKAnJBLoateus3Cje0OaTjay2CdUktxDHUww&s", "title": "Cloths"},
    {"img":"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTKAnJBLoateus3Cje0OaTjay2CdUktxDHUww&s", "title": "Cloths"},
  ];






  @override
  Widget build(BuildContext context) {
    
    int currentIndex = 1;

    MySnackBar(message, context) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message), duration: Duration(seconds: 1)),
      );
    }

   








    return Scaffold(
      appBar: DefaultAppBar(context),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context)=>AddProduct()));
          MySnackBar("Add New Item", context);
        },
        elevation: 10,
        backgroundColor: Colors.white,
        child: Icon(Icons.add, size: 30),
      ),

      bottomNavigationBar: DefaultBottomNavBar(context, currentIndex),

      drawer: DefaultDrawer(context),
      body: //ListView
      /*
      ListView.builder(
        itemCount: MyItems.length,
        itemBuilder: (context, index){
          return GestureDetector(
            onTap: () {
              MySnackBar(MyItems[index]["title"], context);
            },
            child: Container(
              height: 250,
              width: double.infinity,
              margin: EdgeInsets.all(5),
              child: Image.network(MyItems[index]["img"]!),
            ),
            
          );

        }
      ),
*/


            /*  GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 5,
                ), 
                itemCount: MyItems.length,
                itemBuilder: (context, index){
                  return GestureDetector(
                     onTap: () {
                        MySnackBar(MyItems[index]["title"], context);
                       },
                    child: Container(
                      height: 250,
                      width: double.infinity,
                      margin: EdgeInsets.all(0),
                      child: Image.network(MyItems[index]["img"]!),
                      

                    ),
                  );
                }
              ),
              */
                


                SingleChildScrollView(
                  //scrollDirection: Axis.horizontal,
                  
                   scrollDirection: Axis.vertical,
                   physics: CarouselScrollPhysics(),
                  child: Column( //Row
                  
                    children: [
                      Container(
                        margin: const EdgeInsets.all(16),
                        height: 200,   //double.infinity,
                        width: double.infinity, //200
                        color: Colors.amber,
                      ),

                      Container(
                         margin: const EdgeInsets.all(16),
                        height: 200,  //double.infinity,
                        width: double.infinity, //200
                        color: const Color.fromARGB(255, 2, 212, 100),
                      ),

                      Container(
                         margin: const EdgeInsets.all(16),
                        height: 200, //double.infinity,
                        width: double.infinity,//200
                        color: const Color.fromARGB(255, 148, 38, 227),
                      ),

                      Container(
                         margin: const EdgeInsets.all(16),
                        height: 200, //double.infinity,
                        width: double.infinity,//200
                        color: Colors.amber,
                      ),

                      Container(
                         margin: const EdgeInsets.all(16),
                        height: 200, //double.infinity,
                        width: double.infinity,//200
                        color: const Color.fromARGB(255, 193, 6, 12),
                      ),

                      Container(
                         margin: const EdgeInsets.all(16),
                        height: 200, //double.infinity,
                        width: double.infinity,//200
                        color: const Color.fromARGB(255, 20, 108, 105),
                      ),

                      Container(
                         margin: const EdgeInsets.all(16),
                        height: 200, //double.infinity,
                       width: double.infinity,//200
                        color: Colors.amber,
                      )
                    ],
                  ),
                ),
               

      

      backgroundColor: Color(0xFFF4F4F9),
    );
  }
}
