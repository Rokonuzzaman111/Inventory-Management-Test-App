//import 'package:first_project/Pages/add_product.dart';
import 'package:first_project/Pages/default_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';




//Inventory


class Inventory extends StatefulWidget {
  const Inventory({super.key});

  @override
  State<Inventory> createState() => _InventoryState();
}

class _InventoryState extends State<Inventory> {

  int currentIndex = 3;

//ListView
  List<String>productItems =["Bed", "Sofa", "Chair"];
  List<String>productDetails =["Hatil Bed", "Kazi Brand Best Sofa", "Hatim,s Strong Wooden Chair"];
  List<int>price =[30000, 50000, 5600];

  var MyItems =[
    {"img":"assets/images/bed.png"},
    {"img":"assets/images/sofa.png"},
    {"img":"assets/images/chair1.png"},
  ];


  //slider
  double rating=0;

  //Switch
  bool isSwithced = false;

  //CheckBox
  bool? isChecked = false;

  //CheckBoxListTilee
  bool? _isChecked = false;

  //ToggleButton
  List<bool>toggleValue=[
    false,
    false,
    false,
    false,
  ];




  
  @override
  Widget build(BuildContext context) {
    //MySnackBar(message, context) {
      //ScaffoldMessenger.of(context).showSnackBar(
        //SnackBar(content: Text(message), duration: Duration(seconds: 1)),
      //);
    //}

   







    return Scaffold(
      appBar: DefaultAppBar(context),

     /*floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context)=>AddProduct()));
          MySnackBar("Add New Item", context);
        },
        elevation: 10,
        backgroundColor: Colors.white,
        child: Icon(Icons.add, size: 30),
      ),*/
      

      bottomNavigationBar: DefaultBottomNavBar(context, currentIndex),

      drawer: DefaultDrawer(context),

      body: Column(crossAxisAlignment: CrossAxisAlignment.center,
        children: [
         
          Flexible(
         child: ListView.builder(
            itemCount: productItems.length,
            itemBuilder: (context, index){
              return GestureDetector(
                child: ListTile(
                    leading: CircleAvatar(
                         radius: 28,
                         backgroundColor: Colors.white,
                            child: ClipOval(
                                child: Image.asset( MyItems[index]["img"]!,width: 40, height: 40, fit: BoxFit.contain,),
                 ),
            ),
                  title: Text(productItems[index]),
                  subtitle: Text(productDetails[index]),
                  trailing: Text(price[index].toString()),
                  tileColor: const Color.fromARGB(255, 205, 176, 232),
                
                 
                  
                ),
              );
            }
          )

          ),


          SizedBox(height: 20,),

          //Slider        
        CupertinoSlider(
            value: rating, 
            onChanged:(newRating){
                setState(() {
                 rating = newRating;
                });
            } ,
            min: 0,
            max: 5,
            divisions: 5,
           
          ),

          SizedBox(height: 20,),

          
          //Switch Button
          Switch(
            
            value: isSwithced, 
             onChanged: (value){
              setState(() {
                isSwithced = value;
              });

             },
             //activeColor: Colors.amber,
             activeThumbColor: Colors.deepPurple,
             //activeTrackColor: Colors.green,
             inactiveThumbColor: const Color.fromARGB(255, 2, 94, 103),
             inactiveTrackColor: const Color.fromARGB(255, 217, 207, 255),
          ),



        SizedBox(height: 20,),

        //CheckBox

        Checkbox(
          value: isChecked, 
          onChanged: (value){
             setState(() {
               isChecked = value;
             });
          },
          activeColor: const Color.fromARGB(255, 130, 10, 68),
          checkColor: const Color.fromARGB(255, 255, 255, 255),
        ),

        

        SizedBox(height: 20,),

        //CheckBoxListTile
        CheckboxListTile(
          title: Text("Hey! Check Me."),
          secondary: Icon(Icons.icecream),
          tileColor: const Color.fromARGB(255, 198, 190, 190),
          value: _isChecked, 
        onChanged: (value){
          setState(() {
            _isChecked = value;
        });
        }
      ),


      SizedBox(height: 20,),

      //ToggleButton
      ToggleButtons(
        children: [
          Icon(Icons.vaccines),
          Icon(Icons.toys),
          Icon(Icons.food_bank),
          Icon(Icons.book),
        ], 
      isSelected: toggleValue,
      onPressed: (int index) {
      setState(() {
        //toggleValue[index] = !toggleValue[index];
        for(int i=0; i < toggleValue.length; i++){
          toggleValue[i] = ( i == index);    //this is for only one selected toggle button. we use  for loop

        }
      });
      },
      selectedColor: Colors.amber,
      //fillColor: Colors.green,
     
      
      
      
      )


      ],

      ),

      


      backgroundColor: Color(0xFFF4F4F9),
    );
  }
}
