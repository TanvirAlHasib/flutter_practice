import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main(){
  runApp(myApp());
}

class myApp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: homePage(),
    );
  }
}

class homePage extends StatefulWidget{
  @override
  State<StatefulWidget> createState() {
    return homeState();
  }
}

class homeState extends State<homePage>{
  int count = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.amber.shade100,
      appBar: AppBar(
        backgroundColor: Colors.amber.shade200,
        centerTitle: true,
        title: Text("Home"),
        actions: [
          Icon(Icons.add),
          SizedBox(width: 11),
          Icon(Icons.logout),
          SizedBox(width: 20)
        ],
      ),
      body: Center(
        child: Text("$count", style: TextStyle(fontSize: 23)),
      ),
      floatingActionButton: FloatingActionButton(onPressed: (){
        setState(() {
          count++;
        });
      }, child: Icon(Icons.add),),
    );
  }
}