import 'package:flutter/material.dart';
import 'package:news_app1/main.dart';
import 'package:news_app1/pages/home.dart';

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 10.0, vertical: 10.0),
          child:Column(
          children: [
            Material(
              elevation: 3.0,
              borderRadius: BorderRadius.circular(30),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: Image.asset(
                  "assets/images/welcome.jpg",
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height/1.7,
                fit: BoxFit.cover,),
              ),
            ),
        
            SizedBox(height: 20,),
        
            Text("News From Around the\n       World for you",style: TextStyle(color: Colors.black, fontSize: 27.0, fontWeight: FontWeight.bold),),
            Text("Best Time To Read The News\n                  is now!",style: TextStyle(color: Colors.black, fontSize: 18.0, fontWeight: FontWeight.w500),),
        
            SizedBox(height: 40,),
        
            Container(
              width: MediaQuery.of(context).size.width/1.2,
              child: Material(
                borderRadius: BorderRadius.circular(40),
                elevation: 5.0,
                child: Container(
                  child: GestureDetector(
                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=> Home()));
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 15.0,),
                      decoration: BoxDecoration(color: Colors.blue, borderRadius: BorderRadius.circular(40)),
        
        
                    child: Center(child: Text("Get Started", style: TextStyle(color: Colors.white, fontSize:  16.0, fontWeight: FontWeight.w500),)),),
                  ),
                ),
              ),
            ),
          ],
        ),),
      ),
    );
  }
}
