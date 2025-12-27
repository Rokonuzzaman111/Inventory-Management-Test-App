
import 'package:first_project/Pages/default_data.dart';
import 'package:first_project/Pages/product_details.dart';
import 'package:flutter/material.dart';


enum ProductEnum{small, medium, large}

//Add-Product



class AddProduct extends StatefulWidget {
  const AddProduct({super.key});

  

  @override
  State<AddProduct> createState() => _AddProductState();
}


class _AddProductState extends State<AddProduct> {
  
  final _Productcontroller = TextEditingController();
  final _Descriptioncontroller = TextEditingController();


  int currentIndex = 2;

  bool? isChecked = false;


  ProductEnum? _productEnum;

  final _keyform = GlobalKey<FormState>();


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
    return Scaffold(
      appBar: DefaultAppBar(context),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          MySnackBar("Add New Item", context);
        },
        elevation: 10,
        backgroundColor: Colors.white,
        child: Icon(Icons.add, size: 30),
      ),

      bottomNavigationBar: DefaultBottomNavBar(context, currentIndex),

      drawer: DefaultDrawer(context),

      

      body: Container(
        padding: EdgeInsets.all(20),
        
        child: ListView(
          children: [


            Form(
              key: _keyform,
              child: Column(
                children: [

                      TextFormField(
               validator: (value){
                if(value ==null || value.isEmpty){
                  return 'Please Enter Value';

                }
              
                return null;

               },
              controller: _Productcontroller,
             
              decoration: InputDecoration(
                
                label: Text("Product name"),
                prefixIcon: Icon(Icons.production_quantity_limits),
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 18,),

            TextFormField(
                validator: (value){
                if(value ==null || value.isEmpty){
                  return 'Please Enter Value';

                }
              
                return null;

               },

              
              
              controller: _Descriptioncontroller,
            
              
              decoration: InputDecoration(
                label: Text("Product description"),
                prefixIcon: Icon(Icons.description),
                border: OutlineInputBorder(),
              ),
            ),


            SizedBox(height: 18,),

           CheckboxListTile(
          title: Text("Top Product"),
          secondary: Icon(Icons.card_giftcard),
          tileColor: const Color.fromARGB(255, 188, 245, 204),
          
          value: isChecked, 
        onChanged: (value){
          setState(() {
            isChecked = value;
        });
        }
      ),


            SizedBox(height: 20,),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            
            children: [
              
              Expanded(
                child: RadioListTile<ProductEnum>(
                  value: ProductEnum.small,
                  groupValue: _productEnum,
                  onChanged: (value) {
                     setState(() {
                       _productEnum = value;
                     });
                  },
                  title: Text(ProductEnum.small.name, style: TextStyle(fontSize: 11),),
                  tileColor: const Color.fromARGB(255, 207, 255, 248),
                  dense: true,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(15)
                    
                  ),
                ),
              ),

              SizedBox(width: 8,),
       
              Expanded(
             child: RadioListTile<ProductEnum>(
              value: ProductEnum.medium,
              
              groupValue: _productEnum,
              onChanged: (value) {
                 setState(() {
                   _productEnum = value;
                 });
              },
              title: Text(ProductEnum.medium.name, style: TextStyle(fontSize: 11),),
              tileColor: const Color.fromARGB(255, 207, 255, 248),
              
               shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(15)
                    
                  ),
              ),
           ),

              SizedBox(width: 8,),

              Expanded(
             child: RadioListTile<ProductEnum>(
              value: ProductEnum.large,
              groupValue: _productEnum,
              onChanged: (value) {
                 setState(() {
                   _productEnum = value;
                 });
              },
              title: Text(ProductEnum.large.name, style: TextStyle(fontSize: 11),),
              tileColor: const Color.fromARGB(255, 207, 255, 248),
               dense: true,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(15)
                    
                  ),
                       ),
           ),

        ],
      ), 

      
           SizedBox(height: 30,),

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
 )
),

SizedBox(height: 20,),
 
            SubmitBtn(context),

          ],
        ),
      ),


      
      
      
        
          


    

      
            

          
          

      backgroundColor: Color(0xFFF4F4F9),
      
    );
  }


    SubmitBtn(BuildContext context){
    return ElevatedButton(
      onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>ProductDetails(productName: _Productcontroller.text, productDescription: _Descriptioncontroller.text,)));
        
        
      }, 
    child: Text("Sibmit".toUpperCase()),
    );

  }
}



  