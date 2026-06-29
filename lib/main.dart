import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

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

class homePage extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade400,
      appBar: AppBar(
        backgroundColor: Colors.black54,
        centerTitle: true,
        title: Text("Home", style: TextStyle(color: Colors.white),),
      ),
      body: Center(
        child: SizedBox(
          width: 350,
          height: 550,
          child: Card(
            elevation: 5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10)
            ),
            child: Container(
              padding: EdgeInsets.all(8),
              child: Column(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        image: DecorationImage(image: AssetImage("assets/image/profile_1.jpg"), fit: BoxFit.cover),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(8.0, 8.0, 8.0, 5.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text("Tanvir Al Hasib", style: TextStyle(color: Colors.black, fontWeight: FontWeight(800), fontSize: 15),),
                        SizedBox(
                          width: 5,
                        ),
                        SvgPicture.asset(
                          "assets/icon/verified_badge.svg",
                          width: 19,
                          height: 19,
                          colorFilter: const ColorFilter.mode(Colors.green, BlendMode.srcIn),
                        )
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Text("mobile application developer who focused on making best quality app according to the trend and need with professionalism.", style: TextStyle(
                      color: Colors.black87,
                      fontSize: 12
                    ),),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        Icon(Icons.people_outline, color: Colors.black87, size: 17,),
                        SizedBox(
                          width: 3,
                        ),
                        Text("1000++", style: TextStyle(
                          color: Colors.black,
                          fontSize: 13,
                          fontWeight: FontWeight(700),
                        ),),
                        Spacer(
                          flex: 1,
                        ),
                        Icon(Icons.checklist_outlined, color: Colors.black87, size: 17,),
                        SizedBox(
                          width: 3,
                        ),
                        Text("16", style: TextStyle(
                          color: Colors.black,
                          fontSize: 13,
                          fontWeight: FontWeight(700),
                        ),),
                        Spacer(
                          flex: 2,
                        ),
                        Container(
                          padding: EdgeInsets.fromLTRB(10, 4, 10, 4),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.grey.shade200,
                                Colors.grey.shade600,
                              ],
                              tileMode: TileMode.mirror,
                            ),
                          ),
                          child: Text("Follow +",
                            style: TextStyle(
                              color: Colors.black87,
                              fontWeight: FontWeight(500),
                              fontSize: 13
                            ),
                          ),
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}