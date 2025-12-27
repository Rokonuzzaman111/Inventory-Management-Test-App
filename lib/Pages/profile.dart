
import 'package:first_project/Pages/default_data.dart';
import 'package:flutter/material.dart';



//Profile


class Profile extends StatefulWidget {
  Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {

   int currentIndex = 4;

   
//pageview
  int currentPage = 0;



  
  @override
  Widget build(BuildContext context) {



    final _controllar = PageController();





    return Scaffold(
      appBar: DefaultAppBar(context),

      

      bottomNavigationBar: DefaultBottomNavBar(context, currentIndex),

      drawer: DefaultDrawer(context),

      body: PageView(

        controller: _controllar,
        scrollDirection: Axis.horizontal,
        //pageSnapping: false,
        onPageChanged: (index){
          setState(() {
            currentPage=index;
            
          });
          
        },


        children: [
           Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
               Container(
                height: 200,
                width: 200,
                child: Image.asset("assets/images/pie-removebg-preview.png" ,fit: BoxFit.fill,)
                ),
               SizedBox(height: 20,),
               Text("Find Your Hapiness", style: TextStyle(fontSize: 20),),
               Padding(
                padding: EdgeInsetsGeometry.symmetric(horizontal: 40, vertical: 40),
                child: Text(
                  "Happiness is a complex and multifaceted emotion that encompasses a range of positive feelings, from contentment to intense joy ", 
                  style: TextStyle(fontSize: 20),
                  textAlign: TextAlign.justify,
                  ),
               ),
               pageViewIcon()
               
              
            ],
           ),

            Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
               Container(
                height: 200,
                width: 200,
                
                child: Image.asset("assets/images/bar.png", fit: BoxFit.contain,)
               ),
               SizedBox(height: 20,),
               Text("Find Your Hapiness", style: TextStyle(fontSize: 20),),
               Padding(
                padding: EdgeInsetsGeometry.symmetric(horizontal: 40, vertical: 40),
                child: Text(
                  "Happiness is a complex and multifaceted emotion that encompasses a range of positive feelings, from contentment to intense joy ", 
                  style: TextStyle(fontSize: 20),
                  textAlign: TextAlign.justify,
                  ),
               ),
               pageViewIcon()
               
              
            ],
           ),

            Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
               Container(
                height: 200,
                width: 200,
                child: Image.asset("assets/images/pie1.png", fit: BoxFit.fill,)
                ),
               SizedBox(height: 20,),
               Text("Find Your Hapiness", style: TextStyle(fontSize: 20),),
               Padding(
                padding: EdgeInsetsGeometry.symmetric(horizontal: 40, vertical: 40),
                child: Text(
                  "Happiness is a complex and multifaceted emotion that encompasses a range of positive feelings, from contentment to intense joy ", 
                  style: TextStyle(fontSize: 20),
                  textAlign: TextAlign.justify,
                  ),
               ),
               pageViewIcon()
               
              
            ],
           )

        
        ],

        

      ),

      


        
      
     

      backgroundColor: Color(0xFFF4F4F9),
    );
  }

  Widget pageViewIcon(){
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        currentPage==0? Icon(Icons.circle, size: 20, color: Colors.brown,) : Icon(Icons.circle_outlined, size: 20, ),
        currentPage==1? Icon(Icons.circle, size: 20, color: Colors.brown,) : Icon(Icons.circle_outlined, size: 20, ),
        currentPage==2? Icon(Icons.circle, size: 20, color: Colors.brown,) :  Icon(Icons.circle_outlined,size: 20, ),
      ],
    );


  }
}

