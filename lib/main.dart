
import 'package:flutter/material.dart';
import 'Pages/home_activity.dart';


main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomeActivity(),
      // theme: ThemeData(primarySwatch: Colors.blue,),
      //darkTheme: ThemeData(primarySwatch: Colors.brown,),
      debugShowCheckedModeBanner: false,
      color: Colors.brown,

      
    );
  }

}



