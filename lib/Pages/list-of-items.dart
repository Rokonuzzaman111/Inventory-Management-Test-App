

import 'package:first_project/Pages/default_data.dart';
import 'package:flutter/material.dart';




//List Of Items

  class ListOfItems extends StatefulWidget{
      const ListOfItems({super.key});


  @override
   ListOfItemsState createState() => ListOfItemsState();

 
  }



  class ListOfItemsState extends State<ListOfItems>{


       int counter = 1;

       List<String> CategoryList=[
        "Cloths",
        "Devices",
        "Foods",
        "Books",
        "Toys",
       ];
      
       String? _SelectedValue;

  


     

 
     
     
     




    @override
  Widget build(BuildContext context) {

   int currentIndex = 0;
   
   
 


    





    return Scaffold(
      appBar: DefaultAppBar(context),

      floatingActionButton: Stack(
        children: [
          Positioned(
            left: 30,
            bottom: 20,
            child: FloatingActionButton(
        onPressed: () {
          setState(() {
            counter -= 1;
          });
         
        },
        
        elevation: 10,
        backgroundColor: Colors.white,
        child: Icon(Icons.remove, size: 30),
      ), 
          ),



          Positioned(
            right: 0,
            bottom: 20,
            child: FloatingActionButton(
        onPressed: () {
          setState(() {
            counter += 1;
          });
         
        },
        
        elevation: 10,
        backgroundColor: Colors.white,
        child: Icon(Icons.add, size: 30),
      ), 
          )






        ],
      ),

      bottomNavigationBar:DefaultBottomNavBar(context, currentIndex),

      drawer: DefaultDrawer(context),

      body: Container(
        child: ListView(
        
        children: [ 
           Column(
          
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text("Add Items"),
            Divider(
              height: 20,
            ),

            Text('$counter'),

            SizedBox(height: 20,),

            Stack(
              children: [

                Container(
                    height: 150,
                    width: 150,
                    child: Image.asset("assets/images/bar.png", fit: BoxFit.fill,),

                ),

                Positioned(
                   top: 25,
                 left: 30,
                   child: Text(
                       "Hello Flutter Developers",
                      style: TextStyle(
                      color: const Color.fromARGB(255, 0, 0, 0), 
                     fontSize: 10,
                      fontWeight: FontWeight.bold,
        ),
      ),
    ),

 
                
  ],
),



           SizedBox(height: 20,),
//Wrap Means data overwrite hole automatically niser line e niye asbe..
     Wrap(
      spacing: 10,
      runSpacing: 5,

      children: [
        Chip(label: Text("Chocolate")),
        Chip(label: Text("Chips")),
        Chip(label: Text("Fruits")),
        Chip(label: Text("Toys")),
        Chip(label: Text("Cloths")),
        Chip(label: Text("Books")),
        ActionChip(label: Text("Click Me"),onPressed: (){print("Chip clicked!");}, )/// button
      ],
     ),


     SizedBox(height: 20,),

  Row(
  children : [
     Flexible(
      flex: 3,
      child: Container(
        height: 50,
        color: Colors.blueGrey,
      )
     ),

       Flexible(
      flex: 2,
      child: Container(
        height: 50,
        color: Colors.amberAccent,
      )
     ),


      Flexible(
      flex: 1,
      child: Container(
        height: 50,
        color: Colors.brown,
      )
     ),







    ],
   ),  




   SizedBox(height: 20,),

  Row(
  children : [
     Expanded(
      flex: 3,
      child: Container(
        height: 50,
        color: Colors.blueGrey,
      )
     ),

       Expanded(
      flex: 2,
      child: Container(
        height: 50,
        color: Colors.amberAccent,
      )
     ),


      Expanded(
      flex: 1,
      child: Container(
        height: 50,
        color: Colors.brown,
      )
     ),
    ],
   ),  







SizedBox(height: 20,),

         Container(
  height: 100,
  width: 150,
  color: Colors.grey[300],
  child: FittedBox(
    fit: BoxFit.contain, // cover, fill, contain, scaleDown ইত্যাদি
    child: Image.asset("assets/images/Representation-of-Double-Bar-Graph.png")
  ),
),


  

     SizedBox(height: 20,),
      Row(
        mainAxisAlignment: MainAxisAlignment.center,


        children: [
          Stack(
            children: [
           Container(
            height:50,
            width: 400,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(20)),
              color: const Color.fromARGB(255, 231, 224, 224)
            ),

             ),
             Positioned(
               left: 350,
              child: IconButton(
                onPressed: (){},

                /*
                icon: Image.asset("assets/images/check-mark.png",
              height: 10,
              width: 10,
              ),
                */


              icon: Icon(Icons.search),
              iconSize: 35,
              color: const Color.fromARGB(255, 65, 6, 129),
              highlightColor: const Color.fromARGB(255, 234, 103, 149),
              
              )
              )

            ],
          ),
        ],
      ),

      SizedBox(height: 20,),

//DropDownButton
      SizedBox(
        
        width: 400,
        child:  DropdownButtonFormField(
          
        value: _SelectedValue,
        items: CategoryList.map(
          (e){
            return DropdownMenuItem(child: Text(e), value: e, );

          }
        ).toList(),
        onChanged: (Val){
          setState(() {
            _SelectedValue=Val as String;
          });

        },
        decoration: InputDecoration(
       
          labelText: "Category",
          contentPadding: EdgeInsets.only(left: 50),
          border: OutlineInputBorder(
            
            borderSide: BorderSide(width: 1.1)
          ),
        ),
        hint: Text("Select Category"),
        dropdownColor: const Color.fromARGB(255, 216, 85, 199),
        
        
      ),
    )

      

     
          ],
        ),
        ],
        ),
      ),

      backgroundColor: Color(0xFFF4F4F9),
    );
   }
  }
  