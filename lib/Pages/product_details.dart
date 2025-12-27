import 'package:flutter/material.dart';


class ProductDetails extends StatefulWidget {
  
   ProductDetails({super.key,  required this.productName, required this.productDescription});
   final String productName;
   final String productDescription;

  @override
  State<ProductDetails> createState() => _ProductDetails();

 

}

class _ProductDetails extends State<ProductDetails> {

 




  @override
  Widget build(BuildContext context) {
     return Scaffold(
      appBar: AppBar(
        title: Text("Product Details",style: TextStyle(fontSize: 25),) ,
        backgroundColor: const Color.fromARGB(255, 107, 255, 179) ,
      ),

      body: ListView(
        children: [
          ListTile(
            leading: Icon(Icons.inventory_2),
            title: Text(widget.productName),
            subtitle: Text(widget.productDescription),

          ),





        ],
        

        
      ),
      
     );
  }
}