import 'package:flutter/material.dart';
import 'package:news_app/pages/home.dart';

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        margin: EdgeInsets.symmetric(horizontal: 10.0, vertical: 10.0,),
        child: Column(
          children: [
            Material(
              elevation: 3.0,
              borderRadius: BorderRadius.circular(35),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(35),
                child: Image.asset(
                  "images/building.jpg",
                  width: MediaQuery.of(context).size.width,
                  height: MediaQuery.of(context).size.height/1.7,
                  fit: BoxFit.cover,
                ),
              ),
            ), 
            SizedBox(height: 20.0,),
            Text("News from around the\n       World for you!", style: TextStyle(color: Colors.black, fontSize: 30, fontWeight: FontWeight.bold),),
            SizedBox(height: 20.0,),
            Text("Best time to read, take your time to read a\n                  little more of this world. ", style: TextStyle(color: Colors.black45, fontSize: 18.0, fontWeight: FontWeight.bold),),
            SizedBox(height: 30.0,),
            GestureDetector(
              onTap: (){
                Navigator.push(context, 
                MaterialPageRoute(builder: (context)=>const Home()),
                );
                
              },
            child: Material(
              borderRadius:BorderRadius.circular(30,),
              elevation: 5.0,
              child: Container(
                width: MediaQuery.of(context).size.width/1.2 ,
                padding: EdgeInsets.symmetric(vertical: 15.0),
                decoration: BoxDecoration(
                  color: Colors.blue,  
                  borderRadius:BorderRadius.circular(30,),
                  ),
                child: Center(child: 
                Text("Get Started", 
                style: TextStyle(
                  color: Colors.white, 
                fontSize: 25, 
                fontWeight: FontWeight.w500), 
                ),
                ),
              ),
            ),
            ),

      ],),),
 

    );
  }
}