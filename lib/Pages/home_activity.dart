import 'package:first_project/Pages/add_product.dart';
import 'package:first_project/Pages/default_data.dart';
import 'package:first_project/Pages/inventory.dart';
import 'package:flutter/material.dart';
import 'dashboard.dart';




class HomeActivity extends StatelessWidget {
  const HomeActivity({super.key});
  @override
  Widget build(BuildContext context) {

    int currentIndex = 0;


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

      body: Container(
        padding: EdgeInsets.only(top: 7),
        child: ListView(
          children: [
            Padding(
              padding: EdgeInsets.only(left: 15),
            child: 
              Text(
              "Welcome Back, Rokonuzzaman!",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 62, 13, 107),
                fontSize: 25,
              ),
            ),
           ), 
           Padding(
               padding: EdgeInsets.only(left: 15),
            child:  
              Text(
                "Today is Monday, June 10",
                style: TextStyle(
                  color: const Color.fromARGB(255, 42, 37, 37),
                ),
              ),
             ),
            SizedBox(height: 25),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
               children: [

                InkWell(
                 onTap: () {
                   Navigator.push(context, MaterialPageRoute(builder: (context)=>Inventory()));
                 },

               child: Container(

                  height: 140,
                  width: 130,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(20)),
                    color: const Color.fromARGB(255, 255, 255, 255),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center, // vertical center
                    crossAxisAlignment: CrossAxisAlignment.center, // horizontal center
                    children: [

                      
                      
                      Container(
                        height: 70,
                        width: 70,
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 234, 204, 255),
                         borderRadius: BorderRadius.all(Radius.circular(100)),
                        ),
                       
                       child: Center(
                        child: SizedBox(
                          height: 40,
                          width: 40,
                          child: Image.asset(
                            "assets/images/check-list.png",
                            fit:BoxFit.contain,
                          ),
                        ),
                       ),
                          
                            
                          
                      ),
                      SizedBox(height: 20,),
                      Text("Inventory List"),
                    ],
                  ),
                ),
              ), 

                Container(
                 
                  height: 140,
                  width: 130,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(20)),
                    color: const Color.fromARGB(255, 255, 255, 255),
                  ),

                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center, // vertical center
                    crossAxisAlignment: CrossAxisAlignment.center, // horizontal center
                    children: [
                      Container(
                        height: 70,
                        width: 70,
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 234, 204, 255),
                         borderRadius: BorderRadius.all(Radius.circular(100)),
                        ),
                          child: Center(
                        child: SizedBox(
                          height: 40,
                          width: 40,
                          child: Image.asset(
                            "assets/images/pie-chart.png",
                            fit:BoxFit.contain,
                          ),
                        ),
                       ),
                      ),
                      SizedBox(height: 20,),
                      Text("Charts"),
                    ],
                  ),
                ),

                InkWell(
                 onTap: () {
                   Navigator.push(context, MaterialPageRoute(builder: (context)=>Dashboard()));
                 }, 

                child: Container(
                 
                  height: 140,
                  width: 130,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(20)),
                    color: const Color.fromARGB(255, 255, 255, 255),
                  ),

                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center, // vertical center
                    crossAxisAlignment: CrossAxisAlignment.center, // horizontal center
                    children: [

                      
                       Container(
                        height: 70,
                        width: 70,
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 234, 204, 255),
                         borderRadius: BorderRadius.all(Radius.circular(100)),
                        ),
                         child: Center(
                        child: SizedBox(
                          height: 40,
                          width: 40,
                          child: Image.asset(
                            "assets/images/data.png",
                            fit:BoxFit.contain,
                            
                          ),
                        ),
                       ),
                      ),
                    
                      SizedBox(height: 20,),
                      Text("Dashboard"),
                    ]
                    
                )
                
                ),
                ),
                

               ],
           
            ),
         
      SizedBox(height: 10),
        Row(
          children: [
           Padding(
            padding: EdgeInsets.only(left: 15),
            child: Text(
              "Inventory Summary",
              style: TextStyle(
                color: Color.fromARGB(255, 62, 13, 107),
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
              
            ),
           ),
           
           Padding(
            padding: EdgeInsets.only(left: 200),
            child: Text(
              "View All",
              style:TextStyle(
                color: Color.fromARGB(255, 62, 13, 107),
                fontSize: 14,
                fontWeight: FontWeight.bold,

              )
            ),
          )
        ]
      ),
      SizedBox(height: 16,),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Container(
            
            height: 220,
            width: 432,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: const Color.fromARGB(255, 255, 255, 255),
              gradient: LinearGradient(
                colors: [
          Color(0xFF6A5BFF),
        Color(0xFFB08CFF),
        Color(0xFFE5CCFF),


                ]
              )
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children:  [
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 15, top: 10),
                      child: Text(
                        "Total Items",
                        style: TextStyle(
                          color: const Color.fromARGB(255, 0, 0, 0),
                          fontSize: 17,
                    
                        ),
                      ),
                      
                    ),
                    SizedBox(height: 5,),
                    Text(
                      "1,243",
                      style: TextStyle(
                        fontSize: 20,
                        color: const Color.fromARGB(255, 0, 0, 0)
                      ),
                      ),





              SizedBox(height: 10,),
                     Container(
                    height: 120,
                    width: 160,
                    //color: Colors.amber,
                    child: Column(
                      
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        
                        Text(
                          "📦Categories: 6",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: const Color.fromARGB(255, 255, 255, 255)
                          ),
                          
                        ),
                        Text(
                          "📦Suppliers: 14",
                           style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                           color: const Color.fromARGB(255, 248, 254, 255)
                          ),
                          
                        ),
                        Text(
                          "📦Total Brands: 32",
                           style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: const Color.fromARGB(255, 255, 255, 255)
                          ),
                          
                          ),
                      ],
                    ),

                    
                  ),

  
                  ],
                  
                ),

                   Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 15, top: 10),
                      child: Text(
                        "Low Stocks",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 17,
                    
                        ),
                      ),
                      
                    ),
                    SizedBox(height: 5,),
                    Text(
                      "28",
                      style: TextStyle(
                        fontSize: 20,
                        color: const Color.fromARGB(255, 255, 0, 0)
                      ),
                      ),
                  
                      
                  ],

                  
                  
                ),

                     Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 15, top: 10),
                      child: Text(
                        "Out of Stocks",
                        style: TextStyle(
                          color: const Color.fromARGB(255, 0, 0, 0),
                          fontSize: 17,
                    
                        ),
                      ),
                      
                    ),
                    SizedBox(height: 5,),
                    Text(
                      "12",
                      style: TextStyle(
                        fontSize: 20,
                        color: const Color.fromARGB(255, 194, 7, 7)
                      ),
                      ),

         SizedBox(height: 10,),
              Container(
                    height: 120,
                    width: 150,
                    //color: Colors.amber,
                    child: Image.asset(
                      "assets/images/pie1.png",
                      
                      fit: BoxFit.contain,
                    ),

                  ),

                      


                  ],
                  
                ),

               
   




               
              ],

              
              

            ),
          


            
          ),
          
          
        ],
      ),
       SizedBox(height: 35),
        Row(
          children: [
           Padding(
            padding: EdgeInsets.only(left: 15,),
            child: Text(
              "Recent Activity",
              style: TextStyle(
                color: Color.fromARGB(255, 62, 13, 107),
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
              
            ),
           ),
           
           Padding(
            padding: EdgeInsets.only(left: 240),
            child: Text(
              "See All",
              style:TextStyle(
                color: Color.fromARGB(255, 62, 13, 107),
                fontSize: 14,
                fontWeight: FontWeight.bold,

              )
            ),
          )
        ]
      ),
      SizedBox(height: 25,),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Container(
            height: 60,
            width: 440,
            
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
               color: const Color.fromARGB(255, 255, 255, 255),
            ),
            
            child: Row(
              children: [
                Container(
                  margin: EdgeInsets.only(left: 10),
                  height: 50,
                  width: 50,
                   decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(100),
               color:Color(0xFFE8D5F9),
               
            ),
             child: Center(
                child: SizedBox(
                  height: 40,
                  width: 28,
                  child: 
                  Image.asset(
                    "assets/images/up-arrow.png",
                    fit: BoxFit.contain,
                  ),
                ), 
              ),
                ),

                 SizedBox(width: 15,),
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                
                  Text(
                    "Received 24 Wireless Headphones  ",
                    
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  
                 
                 Text(
                    
                    "Today, 9:45 AM",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: const Color.fromARGB(255, 82, 76, 76),
                      
                    ),
                  )
                 
                ],
                 ),
                
              ],
            )
            
          
            
          ),
          

        ],
      ),


       SizedBox(height: 20,),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Container(
            height: 60,
            width: 440,
            
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
               color: const Color.fromARGB(255, 255, 255, 255),
            ),
            child: Row(
              children: [
                Container(
                  margin: EdgeInsets.only(left: 10),
                  height: 50,
                  width: 50,
                   decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(100),
               color:Color(0xFFE8D5F9),
               
            ),
             child: Center(
                child: SizedBox(
                  height: 40,
                  width: 28,
                  child: 
                  Image.asset(
                    "assets/images/down-arrow.png",
                    fit: BoxFit.contain,
                  ),
                ),
              ),
                ),
                SizedBox(width: 15,),
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                
                  Text(
                    "Shipped 12 Smart Watches          ",
                    
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  
                 
                 Text(
                    
                    "Yesterday, 4:30 PM",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: const Color.fromARGB(255, 82, 76, 76),
                      
                    ),
                  )
                 
                ],
                 ),
              ],
            )
          )
          
        ],
      ),

       SizedBox(height: 20,),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Container(
            height: 60,
            width: 440,
            
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
               color: const Color.fromARGB(255, 255, 255, 255),
            ),
            child: Row(
              children: [
                Container(
                  margin: EdgeInsets.only(left: 10),
                  height: 50,
                  width: 50,
                   decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(100),
               color:Color(0xFFE8D5F9),
               
            ),
             child: Center(
                child: SizedBox(
                  height: 40,
                  width: 25,
                  child: 
                  Image.asset(
                    "assets/images/warning.png",
                    fit: BoxFit.contain,
                  ),
                ),
              ),
                ),

                 SizedBox(width: 15,),
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                
                  Text(
                    "Low stock alert: Bluetooth Speakers          ",
                    
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  
                 
                 Text(
                    
                    "Yesterday, 2:15 PM",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: const Color.fromARGB(255, 82, 76, 76),
                      
                    ),
                  )
                 
                ],
                 ),



              ],
            )
          )
        ],
      ),
       SizedBox(height: 20,),
        Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Container(
            height: 60,
            width: 440,
            
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
               color: const Color.fromARGB(255, 255, 255, 255),
            ),
            child: Row(
              children: [
                Container(
                  margin: EdgeInsets.only(left: 10),
                  height: 50,
                  width: 50,
                   decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(100),
               color:Color(0xFFE8D5F9),
               
            ),
             child: Center(
                child: SizedBox(
                  height: 40,
                  width: 25,
                  child: 
                  Image.asset(
                    "assets/images/changes.png",
                    fit: BoxFit.contain,
                  ),
                ),
              ),
                ),

                 SizedBox(width: 15,),
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                
                  Text(
                    "Updated inventory count: Tablets         ",
                    
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  
                 
                 Text(
                    
                    "Jun 9, 11:20 AM",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: const Color.fromARGB(255, 82, 76, 76),
                      
                    ),
                  )
                 
                ],
                 ),



              ],
            )
          )
        ],
      ),

      SizedBox(height: 40,),

      Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          TextButton(
            onPressed: (){},
            child: Text("Button"),
            ),
           SizedBox(width: 10,),
            ElevatedButton(
            onPressed: (){},
            child: Text("Button"),
            style: buttonStyle,
            ),
           SizedBox(width: 10,),
            OutlinedButton(
            onPressed: (){},
            child: Text("Button"),
            ),
        ],
      )

     
    
     
     
      
       
        

          ],
        ),
      ),

      backgroundColor: Color(0xFFF4F4F9),
    );
  }
}

