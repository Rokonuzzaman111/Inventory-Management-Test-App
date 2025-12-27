
import 'package:flutter/material.dart';

class Email extends StatefulWidget {
  const Email({super.key});

  @override
  State<Email> createState() => _Email();
}

class _Email extends State<Email> {
  @override
  Widget build(BuildContext context) {


   
    return DefaultTabController(
      length: 5, 
    child: Scaffold(
      appBar: AppBar(
        title: Text("Hellow Flutter!"),
      ),

      body: Column(
        children: [
          TabBar(
            tabs: [
              Tab(icon: Icon(Icons.home , color: Colors.deepPurple)),
              Tab(icon: Icon(Icons.inventory , color: Colors.deepPurple)),
              Tab(icon: Icon(Icons.person , color: Colors.deepPurple)),
              Tab(icon: Icon(Icons.settings, color: Colors.deepPurple,), ),
            ]
          ),
          Expanded(
            child: TabBarView(
              children: [
                Container(
                  color: const Color.fromARGB(255, 95, 255, 95),
                  child: Center(
                    child: Text("1st Tab"),
                  ),
                ),
                 Container(
                  color: const Color.fromARGB(255, 233, 76, 184),
                  child: Center(
                    child: Text("2nd Tab"),
                  ),
                ),
            
                 Container(
                  color: const Color.fromARGB(255, 110, 97, 209),
                  child: Center(
                    child: Text("3rd Tab"),
                  ),
                ),
                 Container(
                  color: Colors.greenAccent,
                  child: Center(
                    child: Text("4th Tab"),
                    
                  ),
                  
                )
              
            ]
                    ),
          )




        ],
      ),

    )
  );




  }
}