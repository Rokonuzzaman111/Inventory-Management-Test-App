
import 'package:first_project/Pages/about.dart';
import 'package:first_project/Pages/add_product.dart';
import 'package:first_project/Pages/dashboard.dart';
import 'package:first_project/Pages/email.dart';
import 'package:first_project/Pages/home_activity.dart';
import 'package:first_project/Pages/inventory.dart';
import 'package:first_project/Pages/list-of-items.dart';
import 'package:first_project/Pages/profile.dart';
import 'package:first_project/Pages/video_add.dart';
import 'package:flutter/material.dart';


void MySnackBar( message,  context) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(message), duration: Duration(seconds: 1)),
  );
}

 //AppBar----------Default//

PreferredSizeWidget DefaultAppBar(BuildContext context, ){
  return AppBar(
    title: Text("Shiney Inventory"),
    titleSpacing: 2,
    toolbarHeight: 49,
    iconTheme: IconThemeData(color: Colors.white, size: 27),
    titleTextStyle: TextStyle(
      fontSize: 22,
      color: Colors.white,
    ),
    backgroundColor: Color(0xFF53138E),
    actions: [
      //search Button

      IconButton(
        onPressed: () {
          showSearch(context: context, 
          delegate: CustomSearchDelegate(),
          );
        },
        icon: Icon(Icons.search_off_rounded),
        padding: EdgeInsets.only(right: 40),
      ),



      IconButton(
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context)=>Videos()));
          MySnackBar("My Notification", context);
        },
        icon: Icon(Icons.notification_add_outlined),
        padding: EdgeInsets.only(right: 40),
      ),
      IconButton(
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context)=>Profile()));
          MySnackBar("My Profile", context);
        },
        icon: Icon(Icons.account_circle_rounded),
        padding: EdgeInsets.only(right: 20),
      ),
    ],
  );
}








//

class CustomSearchDelegate extends SearchDelegate{


  List<String> searchTerms=[
    'Apple',
    'Banana',
    'Mango',
    'Orange',
    'Pineapple',
    'Grapes',
    'Strawberry',
    'Watermelon',
    'Papaya',
    'Guava',
    'Kiwi',
    'Peach',
    'Cherry',
    'Lemon',
    'Coconut',
  ];

  @override
   List<Widget>buildActions(BuildContext context){
   return [
    IconButton(
      onPressed: (){
        query = '';
      }, 
    icon: const Icon(Icons.clear)
    )

    ];
   }

   @override
   Widget buildLeading(BuildContext context){
    return IconButton(
      onPressed: (){
        close(context, null);

    }, 
    icon: Icon(Icons.arrow_back)
    );

   }

   @override
   Widget buildResults(BuildContext context){
    List<String>matchQuery=[];

    for (var fruits in searchTerms){
      if(fruits.toLowerCase().contains(query.toLowerCase())){
        matchQuery.add(fruits);

      }

    }
   
     return ListView.builder(
      itemCount: matchQuery.length,
      itemBuilder: (context, index){
        var result = matchQuery[index];

        return ListTile(
          title: Text(result),
          onTap:() {
            query = result;
          },
        );

      }
     );
    
   }


@override
   Widget buildSuggestions(BuildContext context){

    List<String>matchQuery=[];

    for (var fruits in searchTerms){
      if(fruits.toLowerCase().contains(query.toLowerCase())){
        matchQuery.add(fruits);

      }

    }
   
     return ListView.builder(
      itemCount: matchQuery.length,
      itemBuilder: (context, index){
        var result = matchQuery[index];

        return ListTile(
          title: Text(result),
          onTap: () {
            query = result;
          }
        );

      }
     );
    
   }



}



//



























//BottomNavBar----------Default//

Widget DefaultBottomNavBar(BuildContext context, int currentIndex) {
  return BottomNavigationBar(
    type: BottomNavigationBarType.fixed,
    backgroundColor: Color(0xFF53138E),
    selectedFontSize: 18,
    iconSize: 26,
    selectedIconTheme: IconThemeData(size: 38),
    selectedItemColor: Color.fromARGB(255, 210, 204, 204),
    unselectedFontSize: 14,
    unselectedItemColor: Colors.white,
    currentIndex: currentIndex,
    onTap: (index) {
      if (index == 0) {
        Navigator.push(context, MaterialPageRoute(builder: (_) => HomeActivity()));
        MySnackBar("Home", context);
      } 

      else if (index == 1) {
        Navigator.push(context, MaterialPageRoute(builder: (_) => Dashboard()));
        MySnackBar("Dashboard", context);
      } 

      else if (index == 2) {
        Navigator.push(context, MaterialPageRoute(builder: (_) => AddProduct()));
        MySnackBar("Add Items", context);
      } 

      else if (index == 3) {
        Navigator.push(context, MaterialPageRoute(builder: (_) => Inventory()));
        MySnackBar("Inventory", context);
      } 
      
      else if (index == 4) {
        Navigator.push(context, MaterialPageRoute(builder: (_) => Profile()));
        MySnackBar("Profile", context);
      }
    },
    items: const [
      BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
      BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: "Dashboard"),
      BottomNavigationBarItem(icon: Icon(Icons.add_circle), label: "Add"),
      BottomNavigationBarItem(icon: Icon(Icons.inventory), label: "Inventory"),
      BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
    ],
  );
}




//Drawer----------Default//

 SignOutAlert(context){
      return showDialog(
        context: context, 
        builder: (BuildContext context){
          return Expanded(
            child: AlertDialog(
              title: Text("Hello Flutter!"),
              content: Text("Do you want to Sign Out!"),
              backgroundColor: const Color.fromARGB(255, 244, 235, 246),
              actions: [
                TextButton(
                  onPressed: (){
                    Navigator.of(context).pop();
                    MySnackBar("Sign Out Successfull", context);
                  }, 
                  child: Text("Yes")
                  ),

                  TextButton(
                  onPressed: (){
                    Navigator.of(context).pop();
                  }, 
                  child: Text("No")
                  )
                  
              ],

            )
            
          );


         },
        );
        
    }



    SignOutSimpleDialog(context){
      return showDialog(
        context: context, 
        builder: (BuildContext context){
          return Expanded(
            child: SimpleDialog(
              title: Text("Hellow Flutter!"),
              contentPadding: EdgeInsets.all(16),
              children: [
                Text("Are you sure to Sign out!"),
                TextButton(
                  onPressed: (){
                    Navigator.of(context).pop();

                  }, 
                child: Text("Close")
                
                )

              ],
              

           )
          );

        }
      );

    }



    //bottomsheet

    bottomSheet(BuildContext context){
      return showModalBottomSheet(
        context: context, 
      builder: (BuildContext context){
        return SizedBox(
          height: 500,
          child: ListView(
            children: [
              Text("sjjsdfjsjkj i fvsdfbhoij pidfsiovhb o jkjjsodfibjoifdkvbj ubfos jhsbv ujbij"),
              Text("sjjsdfjsjkj i fvsdfbhoij pidfsiovhb o jkjjsodfibjoifdkvbj ubfos jhsbv ujbij"),
              Text("sjjsdfjsjkj i fvsdfbhoij pidfsiovhb o jkjjsodfibjoifdkvbj ubfos jhsbv ujbij"),
              Text("sjjsdfjsjkj i fvsdfbhoij pidfsiovhb o jkjjsodfibjoifdkvbj ubfos jhsbv ujbij"),
              Text("sjjsdfjsjkj i fvsdfbhoij pidfsiovhb o jkjjsodfibjoifdkvbj ubfos jhsbv ujbij"),
              Text("sjjsdfjsjkj i fvsdfbhoij pidfsiovhb o jkjjsodfibjoifdkvbj ubfos jhsbv ujbij"),
              Text("sjjsdfjsjkj i fvsdfbhoij pidfsiovhb o jkjjsodfibjoifdkvbj ubfos jhsbv ujbij"),
              

              TextButton(
                onPressed: (){
                  Navigator.pop(context);

                }, 
                child: Text("Exit")
              )
            ],
          )
        

        );
      }

      );
    }















    ButtonStyle buttonStyle=ElevatedButton.styleFrom(
      backgroundColor: const Color.fromARGB(255, 230, 241, 246),
      foregroundColor: Colors.black,
      textStyle: TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.bold,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(10))
      ),
    );






Widget DefaultDrawer(BuildContext context){
  return Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              padding: EdgeInsets.all(0),
              child: UserAccountsDrawerHeader(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color(0xFF0F2027),
                      Color(0xFF203A43),
                      Color(0xFF2C5364),
                    ],
                  ),
                ),

                accountName: Text(
                  "Md.Rokonuzzaman",
                  style: TextStyle(color: Colors.white),
                ),
                accountEmail: Text(
                  "rokonshaon@gmail.com",
                  style: TextStyle(color: Colors.white),
                ),
                currentAccountPicture: CircleAvatar(
                  
                  backgroundImage: AssetImage(
                    "assets/images/profile.png",
                    
                  ),
                ),
                currentAccountPictureSize: Size.square(62),
              ),
            ),
            ListTile(
              leading: Icon(Icons.home),
              title: Text("Home"),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>HomeActivity()));
              },
            ),
            ListTile(
              leading: Icon(Icons.dashboard),
              title: Text("Dashboard"),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>Dashboard()));
              },
            ),
            ListTile(
              leading: Icon(Icons.inventory),
              title: Text("Invenotry"),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>Inventory()));
              },
            ),
            ListTile(
              leading: Icon(Icons.person),
              title: Text("Profile"),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>Profile()));
              },
            ),
            ListTile(
              leading: Icon(Icons.production_quantity_limits),
              title: Text("List Of Items"),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>ListOfItems()));
              },
            ),
            ListTile(
              leading: Icon(Icons.email),
              title: Text("E-mail"),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>Email()));
              },
            ),
            ListTile(
              leading: Icon(Icons.info),
              title: Text("About"),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>About()));
              },
            ),


            SizedBox(height: 320,),

            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(width: 15,),
                ElevatedButton(
                  onPressed: (){SignOutAlert(context);},
                  child: Text("Sign Out"),
                  style: buttonStyle, 
                ),

              ], 
            ),  

                
                 
         SizedBox(width: 20,),
                 Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(width: 15,),
                ElevatedButton(
                  onPressed: (){SignOutSimpleDialog(context);},
                  child: Text("Sign Out"),//Simple Dialog Button
                  style: buttonStyle, 
                ),

              ],

            ),




              SizedBox(width: 20,),
                 Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(width: 15,),
                ElevatedButton(
                  onPressed: (){bottomSheet(context);},
                  child: Text("Bottom Sheet"),//Simple Dialog Button
                  style: buttonStyle, 
                ),

              ],

            )



          ],
           
        ),
      
      );
      
  
}






// Form---------Default//




