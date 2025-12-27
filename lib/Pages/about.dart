import 'package:flutter/material.dart';

class About extends StatelessWidget {
  const About({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("Hero Widgets"),
        ),

        body: SafeArea(
          child: Center(
            child: GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (_)=>detailsHero()));
              },
              child: Hero(
              tag: 'tag-1',  
              child: Image.asset(
                "assets/images/Fultter-Dart.jpg",
              
              ),
            ),
            )
          
        )
        ),
    );
  }
}



class detailsHero extends StatelessWidget {
  const detailsHero({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("Flutter Details"),
        ),
        body: Hero(
          tag: 'tag-1', 
        child: Column(
          children: [
             Image.asset("assets/images/Fultter-Dart.jpg",height: 200, width: 200,),
             SizedBox(height: 10,),
             Wrap(
              children: [
                Text("Flutter is an open-source UI software development kit (SDK) created by Google that allows developers to build beautiful, natively compiled, multi-platform applications from a single codebase. It is a leading cross-platform technology used by a global community of developers and businesses. ")
              ],
             )
          ],
        )
        )
    );
  }
}